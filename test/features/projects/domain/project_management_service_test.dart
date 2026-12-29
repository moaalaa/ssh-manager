import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/security/key_material_store.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/models/ssh_key_metadata.dart';
import 'package:ssh_manager/core/storage/ssh_key_metadata_repository.dart';
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/projects/domain/connection_behavior.dart';
import 'package:ssh_manager/features/projects/domain/project_management_service.dart';
import 'package:ssh_manager/features/projects/domain/project_shortcut.dart';
import 'package:ssh_manager/features/projects/domain/project_template.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/projects/domain/project_validator.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh_keys/domain/ssh_key_usage.dart';
import 'package:ssh_manager/features/ssh_keys/presentation/ssh_keys_providers.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_id_generator.dart';

void main() {
  late AppDatabase db;
  late DriftServerRepository serverRepo;
  late DriftProjectRepository projectRepo;
  late DriftSshKeyMetadataRepository keyRepo;
  late FakeClock clock;
  late ProjectManagementService service;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    serverRepo = DriftServerRepository(db);
    projectRepo = DriftProjectRepository(db);
    keyRepo = DriftSshKeyMetadataRepository(db);
    clock = FakeClock(DateTime.utc(2026, 12, 29, 12, 0, 0));
    service = ProjectManagementService(
      projectRepository: projectRepo,
      keyMetadataRepository: keyRepo,
      idGenerator: FakeIdGenerator(prefix: 'id'),
      clock: clock,
    );

    final now = clock.now();
    await keyRepo.upsert(
      SshKeyMetadata(
        id: 'key-1',
        name: 'Shared Key',
        fingerprint: 'SHA256:SHARED',
        keyType: SshKeyType.ed25519,
        hasPassphrase: false,
        passphraseSaved: false,
        storageMode: KeyStorageMode.secureStore,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await serverRepo.upsertServer(
      Server(
        id: 'srv-1',
        name: 'Server A',
        host: '10.0.0.1',
        port: 22,
        username: 'deploy',
        authMethod: AuthMethod.privateKey,
        sshKeyId: 'key-1',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await serverRepo.upsertServer(
      Server(
        id: 'srv-2',
        name: 'Server B',
        host: '10.0.0.2',
        port: 22,
        username: 'deploy',
        authMethod: AuthMethod.password,
        createdAt: now,
        updatedAt: now,
      ),
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('validates fields and rejects multiline shortcut commands', () {
    final result = const ProjectValidator().validateProject(
      const ProjectDraft(
        serverId: '',
        name: '',
        remotePath: 'bad\npath',
        projectType: ProjectType.custom,
        shortcutGroups: <ShortcutGroupDraft>[
          ShortcutGroupDraft(
            name: '',
            items: <ShortcutItemDraft>[
              ShortcutItemDraft(name: '', command: 'echo 1\necho 2'),
            ],
          ),
        ],
      ),
    );
    expect(result.isValid, isFalse);
    expect(
      result.errors,
      containsAll(<ProjectValidationErrorCode>[
        ProjectValidationErrorCode.serverRequired,
        ProjectValidationErrorCode.nameRequired,
        ProjectValidationErrorCode.remotePathInvalid,
        ProjectValidationErrorCode.shortcutGroupNameRequired,
        ProjectValidationErrorCode.shortcutNameRequired,
        ProjectValidationErrorCode.shortcutCommandMultiline,
      ]),
    );
  });

  test('creates from template, saves notes, duplicates to second server, and updates counts/usages', () async {
    final created = await service.saveProject(
      ProjectDraft(
        serverId: 'srv-1',
        name: 'Portal',
        remotePath: '/var/www/portal',
        projectType: ProjectType.laravel,
        sshKeyId: 'key-1',
        connectionBehavior: ConnectionBehavior.autoConnect,
        shortcutGroups: BuiltInProjectTemplates.laravel.toDraftGroups(),
      ),
    );
    await service.saveNote(
      projectId: created.id,
      content: 'Run composer install on updates',
    );

    final counts = await projectRepo.getProjectCountsByServer();
    expect(counts['srv-1'], 1);

    final usageLookup = CompositeSshKeyUsageLookup(<SshKeyUsageLookup>[
      serverRepo,
      projectRepo,
    ]);
    final usages = await usageLookup.findUsages('key-1');
    expect(
      usages.map((u) => u.kind),
      containsAll(<SshKeyUsageKind>[
        SshKeyUsageKind.server,
        SshKeyUsageKind.project,
      ]),
    );

    // Duplicate onto Server B -> independent copy with valid key retained.
    final copy = await service.duplicateProject(
      sourceProjectId: created.id,
      destinationServerId: 'srv-2',
      newName: 'Portal Backup',
      newRemotePath: '/srv/portal',
    );
    expect(copy.id, isNot(created.id));
    expect(copy.serverId, 'srv-2');
    expect(copy.sshKeyId, 'key-1');

    final copyDetails = await service.getProjectDetails(copy.id);
    expect(copyDetails!.shortcutGroups, hasLength(2));
    expect(copyDetails.noteContent, isEmpty);

    // Delete original -> Server A survives and copy stays intact.
    await service.deleteProject(created.id);
    expect(await serverRepo.getServerById('srv-1'), isNotNull);
    expect(await service.getProjectDetails(copy.id), isNotNull);
  });

  test('guards built-in templates and supports custom template CRUD + saveFromProject', () async {
    expect(
      () => service.deleteCustomTemplate(BuiltInProjectTemplates.laravelId),
      throwsFormatException,
    );

    final project = await service.saveProject(
      const ProjectDraft(
        serverId: 'srv-1',
        name: 'App',
        remotePath: '/srv/app',
        projectType: ProjectType.flutter,
        shortcutGroups: <ShortcutGroupDraft>[
          ShortcutGroupDraft(
            name: 'Checks',
            items: <ShortcutItemDraft>[
              ShortcutItemDraft(name: 'Analyze', command: 'flutter analyze'),
            ],
          ),
        ],
      ),
    );

    final template = await service.saveTemplateFromProject(
      projectId: project.id,
      name: 'My Flutter',
    );
    expect(template.isBuiltIn, isFalse);
    expect(
      (await service.listTemplates()).any((t) => t.id == template.id),
      isTrue,
    );

    await service.deleteCustomTemplate(template.id);
    expect(
      (await service.listTemplates()).any((t) => t.id == template.id),
      isFalse,
    );
  });
}
