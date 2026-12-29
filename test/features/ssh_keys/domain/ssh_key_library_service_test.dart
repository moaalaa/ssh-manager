import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/security/key_material_store.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/models/ssh_key_metadata.dart';
import 'package:ssh_manager/core/storage/ssh_key_metadata_repository.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';
import 'package:ssh_manager/features/ssh_keys/domain/ssh_key_library_service.dart';
import 'package:ssh_manager/features/ssh_keys/domain/ssh_key_usage.dart';

import '../../../helpers/fake_app_private_directory.dart';
import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/fake_ssh_transport.dart';

void main() {
  late Directory tempDir;
  late AppDatabase db;
  late FakeSecretStore secretStore;
  late FakeAppPrivateDirectory dirProvider;
  late KeyMaterialStore keyMaterialStore;
  late FakeSshTransport transport;
  late DriftServerRepository serverRepo;
  late FakeClock clock;
  late SshKeyLibraryService service;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ssh_manager_key_test_');
    db = AppDatabase(NativeDatabase.memory());
    secretStore = FakeSecretStore();
    dirProvider = FakeAppPrivateDirectory(tempDir);
    keyMaterialStore = KeyMaterialStore(
      secretStore: secretStore,
      directoryProvider: dirProvider,
    );
    transport = FakeSshTransport();
    serverRepo = DriftServerRepository(db);
    clock = FakeClock(DateTime.utc(2026, 12, 29, 12, 0, 0));
    service = SshKeyLibraryService(
      metadataRepository: DriftSshKeyMetadataRepository(db),
      keyMaterialStore: keyMaterialStore,
      sshTransport: transport,
      usageLookup: serverRepo,
      idGenerator: FakeIdGenerator(prefix: 'key'),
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
    'imports encrypted key honoring savePassphrase default and opt-out',
    () async {
      transport.inspectHandler = (bytes, passphrase) {
        if (passphrase == null || passphrase.isEmpty) {
          return const SshKeyInspection(
            isValid: false,
            keyType: SshKeyType.unknown,
            isEncrypted: true,
            passphraseRequired: true,
          );
        }
        return const SshKeyInspection(
          isValid: true,
          keyType: SshKeyType.ed25519,
          isEncrypted: true,
          passphraseRequired: false,
          fingerprint: 'SHA256:ENCKEY',
        );
      };

      final sourceBytes = utf8.encode('ENCRYPTED_KEY_DATA');
      final savedDefault = await service.importKey(
        name: 'Work Key',
        keyBytes: sourceBytes,
        passphrase: 'secret-passphrase',
      );
      expect(savedDefault.hasPassphrase, isTrue);
      expect(savedDefault.passphraseSaved, isTrue);
      expect(
        await keyMaterialStore.readPassphrase(savedDefault.id),
        'secret-passphrase',
      );

      final optOut = await service.importKey(
        name: 'Prompt Key',
        keyBytes: sourceBytes,
        passphrase: 'other-passphrase',
        savePassphrase: false,
      );
      expect(optOut.hasPassphrase, isTrue);
      expect(optOut.passphraseSaved, isFalse);
      expect(await keyMaterialStore.readPassphrase(optOut.id), isNull);
    },
  );

  test(
    'supports replace preserving ID, usage lookup, and safe delete',
    () async {
      final imported = await service.importKey(
        name: 'Deploy Key',
        keyBytes: utf8.encode('INITIAL_KEY'),
      );

      await serverRepo.upsertServer(
        Server(
          id: 'srv-1',
          name: 'App Server',
          host: '10.0.0.1',
          port: 22,
          username: 'deploy',
          authMethod: AuthMethod.privateKey,
          sshKeyId: imported.id,
          createdAt: clock.now(),
          updatedAt: clock.now(),
        ),
      );

      final usages = await service.getUsages(imported.id);
      expect(usages, const <SshKeyUsageReference>[
        SshKeyUsageReference(
          kind: SshKeyUsageKind.server,
          id: 'srv-1',
          name: 'App Server',
        ),
      ]);

      transport.nextKeyInspection = const SshKeyInspection(
        isValid: true,
        keyType: SshKeyType.rsa,
        isEncrypted: false,
        passphraseRequired: false,
        fingerprint: 'SHA256:REPLACED',
      );
      final replaced = await service.replaceKey(
        keyId: imported.id,
        newKeyBytes: utf8.encode('REPLACED_KEY'),
      );
      expect(replaced.id, imported.id);
      expect(replaced.keyType, SshKeyType.rsa);
      expect(replaced.fingerprint, 'SHA256:REPLACED');

      await service.deleteKey(imported.id);
      expect(await service.getKeyById(imported.id), isNull);
      expect(await service.loadKeyForConnection(imported.id), isNull);
    },
  );
}
