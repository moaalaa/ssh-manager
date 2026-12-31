import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/ssh_key_metadata_repository.dart';
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/projects/domain/project.dart';
import 'package:ssh_manager/features/projects/domain/project_management_service.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/terminal/data/drift_command_history_repository.dart';
import 'package:ssh_manager/features/terminal/domain/command_history.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_id_generator.dart';

void main() {
  test(
    'CommandHistoryPolicy skips blanks, secret prompts, and inline secrets',
    () {
      expect(
        CommandHistoryPolicy.shouldRecord('', isSecretPromptActive: false),
        isFalse,
      );
      expect(
        CommandHistoryPolicy.shouldRecord(
          'MySecretPass',
          isSecretPromptActive: true,
        ),
        isFalse,
      );
      expect(
        CommandHistoryPolicy.shouldRecord(
          'MYSQL_PWD=abc mysql -u root',
          isSecretPromptActive: false,
        ),
        isFalse,
      );
      expect(
        CommandHistoryPolicy.shouldRecord(
          'php artisan test',
          isSecretPromptActive: false,
        ),
        isTrue,
      );
    },
  );

  test('DriftCommandHistoryRepository deduplicates consecutive entries, caps at 500, and is excluded from project duplication', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final clock = FakeClock(DateTime.utc(2026, 12, 31, 12, 0, 0));
    final serverRepo = DriftServerRepository(db);
    final projectRepo = DriftProjectRepository(db);
    final historyRepo = DriftCommandHistoryRepository(db);
    final now = clock.now();

    await serverRepo.upsertServer(
      Server(
        id: 'srv-1',
        name: 'Srv',
        host: '10.0.0.1',
        port: 22,
        username: 'deploy',
        authMethod: AuthMethod.password,
        createdAt: now,
        updatedAt: now,
      ),
    );
    final project = Project(
      id: 'prj-1',
      serverId: 'srv-1',
      name: 'Shop',
      remotePath: '/var/www/shop',
      projectType: ProjectType.laravel,
      createdAt: now,
      updatedAt: now,
    );
    await projectRepo.saveProjectWithShortcuts(
      project: project,
      groups: const [],
    );

    // Consecutive duplicates suppressed.
    await historyRepo.record(
      id: 'h1',
      projectId: 'prj-1',
      command: 'ls -la',
      createdAt: now,
    );
    await historyRepo.record(
      id: 'h2',
      projectId: 'prj-1',
      command: 'ls -la',
      createdAt: now.add(const Duration(seconds: 1)),
    );
    expect(await historyRepo.listForProject('prj-1'), hasLength(1));

    // Duplicating project excludes command history.
    final mgmt = ProjectManagementService(
      projectRepository: projectRepo,
      keyMetadataRepository: DriftSshKeyMetadataRepository(db),
      idGenerator: FakeIdGenerator(prefix: 'dup'),
      clock: clock,
    );
    final duplicated = await mgmt.duplicateProject(
      sourceProjectId: 'prj-1',
      destinationServerId: 'srv-1',
      newName: 'Shop Copy',
      newRemotePath: '/var/www/shop-copy',
    );
    expect(await historyRepo.listForProject(duplicated.id), isEmpty);

    // FIFO cap at 500 entries.
    for (var i = 0; i < 505; i++) {
      await historyRepo.record(
        id: 'cap-$i',
        projectId: 'prj-1',
        command: 'echo $i',
        createdAt: now.add(Duration(seconds: 10 + i)),
      );
    }
    final entries = await historyRepo.listForProject('prj-1');
    expect(entries.length, CommandHistoryPolicy.maxEntriesPerProject);
    expect(entries.first.command, 'echo 504');
  });
}
