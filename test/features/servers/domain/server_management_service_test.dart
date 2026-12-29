import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/logging/redacting_logger.dart';
import 'package:ssh_manager/core/security/key_material_store.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/drift_diagnostic_repository.dart';
import 'package:ssh_manager/core/storage/ssh_key_metadata_repository.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server_contracts.dart';
import 'package:ssh_manager/features/servers/domain/server_credential_store.dart';
import 'package:ssh_manager/features/servers/domain/server_management_service.dart';
import 'package:ssh_manager/features/servers/domain/server_validator.dart';
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/connection_status.dart';
import 'package:ssh_manager/features/ssh/domain/host_trust_verifier.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_connection_service.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';
import 'package:ssh_manager/features/ssh_keys/domain/ssh_key_library_service.dart';

import '../../../helpers/fake_app_private_directory.dart';
import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/fake_ssh_transport.dart';

void main() {
  late Directory tempDir;
  late AppDatabase db;
  late FakeSecretStore secretStore;
  late FakeSshTransport transport;
  late ServerCredentialStore credentialStore;
  late ServerManagementService service;
  late SshKeyLibraryService keyLibrary;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ssh_manager_srv_test_');
    db = AppDatabase(NativeDatabase.memory());
    secretStore = FakeSecretStore();
    transport = FakeSshTransport();
    final clock = FakeClock(DateTime.utc(2026, 12, 29, 12, 0, 0));
    final serverRepo = DriftServerRepository(db);
    credentialStore = ServerCredentialStore(secretStore);
    keyLibrary = SshKeyLibraryService(
      metadataRepository: DriftSshKeyMetadataRepository(db),
      keyMaterialStore: KeyMaterialStore(
        secretStore: secretStore,
        directoryProvider: FakeAppPrivateDirectory(tempDir),
      ),
      sshTransport: transport,
      usageLookup: serverRepo,
      idGenerator: FakeIdGenerator(prefix: 'key'),
      clock: clock,
    );
    service = ServerManagementService(
      serverRepository: serverRepo,
      credentialStore: credentialStore,
      sshKeyLibrary: keyLibrary,
      sshConnectionService: SshConnectionService(
        transport: transport,
        trustVerifier: HostTrustVerifier(
          repository: DriftTrustedHostRepository(db),
          clock: clock,
        ),
        diagnostics: DriftDiagnosticRepository(
          database: db,
          redactor: SecretRedactor(),
          clock: clock,
        ),
        redactor: SecretRedactor(),
      ),
      projectCountProvider: const ZeroServerProjectCountProvider(),
      connectionStatusProvider:
          const DisconnectedServerConnectionStatusProvider(),
      idGenerator: FakeIdGenerator(prefix: 'srv'),
      clock: clock,
    );
  });

  tearDown(() async {
    await db.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'validates fields and never exposes password in ServerDraft.toString()',
    () {
      const draft = ServerDraft(
        name: '',
        host: 'bad host',
        port: 70000,
        username: '',
        authMethod: AuthMethod.password,
        password: 'MyDraftPassword!',
      );
      final result = const ServerValidator().validate(draft);
      expect(result.isValid, isFalse);
      expect(
        result.errors,
        containsAll(<ServerValidationErrorCode>[
          ServerValidationErrorCode.nameRequired,
          ServerValidationErrorCode.hostInvalid,
          ServerValidationErrorCode.portInvalid,
          ServerValidationErrorCode.usernameRequired,
        ]),
      );
      expect(draft.toString(), isNot(contains('MyDraftPassword!')));
    },
  );

  test('testDraftConnection does not persist server or password', () async {
    const draft = ServerDraft(
      name: 'Unsaved Server',
      host: 'unsaved.example.com',
      port: 22,
      username: 'root',
      authMethod: AuthMethod.password,
      password: 'TempPassword123',
    );
    final result = await service.testDraftConnection(draft);
    expect(result.failureKind, SshTestFailureKind.hostUntrusted);

    final catalog = await service.loadCatalog();
    expect(catalog.summaries, isEmpty);
    expect(secretStore.values, isEmpty);
  });

  test(
    'CRUD, groups, tags, password cleanup on auth switch and delete',
    () async {
      final group = await service.saveGroup(name: 'Production');
      final tag = await service.saveTag(name: 'Docker');
      final key = await keyLibrary.importKey(
        name: 'Prod Key',
        keyBytes: <int>[1, 2, 3, 4],
      );

      final saved = await service.saveServer(
        ServerDraft(
          name: 'API Node',
          host: '10.0.0.20',
          port: 22,
          username: 'ubuntu',
          authMethod: AuthMethod.password,
          password: 'InitialPassword',
          groupId: group.id,
          tagIds: <String>[tag.id],
        ),
      );
      expect(await credentialStore.readPassword(saved.id), 'InitialPassword');

      final catalog = await service.loadCatalog();
      expect(catalog.summaries, hasLength(1));
      expect(catalog.summaries.single.projectCount, 0);
      expect(
        catalog.summaries.single.connectionStatus,
        ConnectionStatus.disconnected,
      );
      expect(
        service.filterSummaries(catalog.summaries, query: 'docker'),
        hasLength(1),
      );

      // Switch to private key -> stored password must be deleted.
      await service.saveServer(
        ServerDraft(
          existingServerId: saved.id,
          name: 'API Node',
          host: '10.0.0.20',
          port: 22,
          username: 'ubuntu',
          authMethod: AuthMethod.privateKey,
          sshKeyId: key.id,
          groupId: group.id,
          tagIds: <String>[tag.id],
        ),
      );
      expect(await credentialStore.readPassword(saved.id), isNull);

      await service.deleteServer(saved.id);
      expect((await service.loadCatalog()).summaries, isEmpty);
    },
  );
}
