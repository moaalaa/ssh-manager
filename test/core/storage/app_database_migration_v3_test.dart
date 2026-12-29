import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/app_lock_config_repository.dart';
import 'package:ssh_manager/core/storage/ssh_key_metadata_repository.dart';
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/projects/domain/connection_behavior.dart';
import 'package:ssh_manager/features/projects/domain/project.dart';
import 'package:ssh_manager/features/projects/domain/project_note.dart';
import 'package:ssh_manager/features/projects/domain/project_shortcut.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ssh_manager_v2_v3_');
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'migrates real SQLite v2 file to v3 preserving v1/v2 rows and FK semantics',
    () async {
      final dbFile = File(p.join(tempDir.path, 'ssh_manager_v2.sqlite'));
      final raw = sqlite3.open(dbFile.path);
      raw.execute('''
        CREATE TABLE app_lock_configs (
          id INTEGER NOT NULL PRIMARY KEY,
          is_configured INTEGER NOT NULL DEFAULT 0,
          biometric_enabled INTEGER NOT NULL DEFAULT 0,
          timeout_value TEXT NOT NULL,
          failed_attempts INTEGER NOT NULL DEFAULT 0,
          lockout_until_epoch_ms INTEGER,
          updated_at_epoch_ms INTEGER NOT NULL
        );
        CREATE TABLE ssh_key_metadata_entries (
          id TEXT NOT NULL PRIMARY KEY,
          name TEXT NOT NULL,
          fingerprint TEXT NOT NULL,
          key_type_value TEXT NOT NULL,
          has_passphrase INTEGER NOT NULL DEFAULT 0,
          passphrase_saved INTEGER NOT NULL DEFAULT 0,
          storage_mode_value TEXT NOT NULL,
          created_at_epoch_ms INTEGER NOT NULL,
          updated_at_epoch_ms INTEGER NOT NULL
        );
        CREATE TABLE diagnostic_entries (
          id TEXT NOT NULL PRIMARY KEY,
          level_value TEXT NOT NULL,
          category TEXT NOT NULL,
          message TEXT NOT NULL,
          created_at_epoch_ms INTEGER NOT NULL
        );
        CREATE TABLE server_groups (
          id TEXT NOT NULL PRIMARY KEY,
          name TEXT NOT NULL UNIQUE,
          created_at_epoch_ms INTEGER NOT NULL,
          updated_at_epoch_ms INTEGER NOT NULL
        );
        CREATE TABLE servers (
          id TEXT NOT NULL PRIMARY KEY,
          name TEXT NOT NULL,
          host TEXT NOT NULL,
          port INTEGER NOT NULL,
          username TEXT NOT NULL,
          auth_method_value TEXT NOT NULL,
          ssh_key_id TEXT REFERENCES ssh_key_metadata_entries(id) ON DELETE SET NULL,
          group_id TEXT REFERENCES server_groups(id) ON DELETE SET NULL,
          created_at_epoch_ms INTEGER NOT NULL,
          updated_at_epoch_ms INTEGER NOT NULL
        );
        CREATE TABLE server_tags (
          id TEXT NOT NULL PRIMARY KEY,
          name TEXT NOT NULL UNIQUE,
          created_at_epoch_ms INTEGER NOT NULL
        );
        CREATE TABLE server_tag_links (
          server_id TEXT NOT NULL REFERENCES servers(id) ON DELETE CASCADE,
          tag_id TEXT NOT NULL REFERENCES server_tags(id) ON DELETE CASCADE,
          PRIMARY KEY (server_id, tag_id)
        );
        CREATE TABLE trusted_host_fingerprints (
          host_key TEXT NOT NULL PRIMARY KEY,
          host TEXT NOT NULL,
          port INTEGER NOT NULL,
          key_type TEXT NOT NULL,
          fingerprint TEXT NOT NULL,
          trusted_at_epoch_ms INTEGER NOT NULL,
          updated_at_epoch_ms INTEGER NOT NULL
        );
        INSERT INTO app_lock_configs (id, is_configured, biometric_enabled, timeout_value, failed_attempts, updated_at_epoch_ms)
        VALUES (1, 1, 0, '5_minutes', 0, 1700000000000);
        INSERT INTO ssh_key_metadata_entries (id, name, fingerprint, key_type_value, has_passphrase, passphrase_saved, storage_mode_value, created_at_epoch_ms, updated_at_epoch_ms)
        VALUES ('key-v2', 'Deploy Key', 'SHA256:V2KEY', 'ed25519', 0, 0, 'secure_store', 1700000000000, 1700000000000);
        INSERT INTO servers (id, name, host, port, username, auth_method_value, ssh_key_id, created_at_epoch_ms, updated_at_epoch_ms)
        VALUES ('srv-v2', 'Core Server', '10.0.0.5', 22, 'deploy', 'private_key', 'key-v2', 1700000000000, 1700000000000);
        INSERT INTO trusted_host_fingerprints (host_key, host, port, key_type, fingerprint, trusted_at_epoch_ms, updated_at_epoch_ms)
        VALUES ('10.0.0.5:22', '10.0.0.5', 22, 'ssh-ed25519', 'SHA256:HOST', 1700000000000, 1700000000000);
        PRAGMA user_version = 2;
      ''');
      raw.close();

      final db = AppDatabase(NativeDatabase(dbFile));
      addTearDown(db.close);

      expect(
        (await DriftAppLockConfigRepository(db).load())?.isConfigured,
        isTrue,
      );
      expect(
        await DriftSshKeyMetadataRepository(db).getById('key-v2'),
        isNotNull,
      );
      expect(
        (await DriftServerRepository(db).getServerById('srv-v2'))?.name,
        'Core Server',
      );
      expect(
        (await DriftTrustedHostRepository(
          db,
        ).findByHostPort('10.0.0.5', 22))?.fingerprint,
        'SHA256:HOST',
      );

      final now = DateTime.utc(2026, 12, 29);
      final projectRepo = DriftProjectRepository(db);
      final project = Project(
        id: 'prj-1',
        serverId: 'srv-v2',
        name: 'API',
        remotePath: '/var/www/api',
        projectType: ProjectType.laravel,
        sshKeyId: 'key-v2',
        connectionBehavior: ConnectionBehavior.autoConnect,
        createdAt: now,
        updatedAt: now,
      );
      await projectRepo.saveProjectWithShortcuts(
        project: project,
        groups: <ProjectShortcutGroup>[
          ProjectShortcutGroup(
            id: 'grp-1',
            projectId: 'prj-1',
            name: 'Artisan',
            sortOrder: 0,
            shortcuts: <ProjectShortcut>[
              ProjectShortcut(
                id: 'sc-1',
                projectId: 'prj-1',
                groupId: 'grp-1',
                name: 'Status',
                command: 'php artisan migrate:status',
                sortOrder: 0,
                createdAt: now,
                updatedAt: now,
              ),
            ],
            createdAt: now,
            updatedAt: now,
          ),
        ],
      );
      await projectRepo.saveNote(
        ProjectNote(
          projectId: 'prj-1',
          content: 'Deploy carefully',
          updatedAt: now,
        ),
      );

      // Deleting key sets project.sshKeyId = null while keeping project intact.
      await DriftSshKeyMetadataRepository(db).delete('key-v2');
      expect((await projectRepo.getProjectById('prj-1'))?.sshKeyId, isNull);

      // Deleting project NEVER deletes its server.
      await projectRepo.deleteProject('prj-1');
      expect(await projectRepo.getProjectById('prj-1'), isNull);
      expect(
        await DriftServerRepository(db).getServerById('srv-v2'),
        isNotNull,
      );
      expect(await projectRepo.getNote('prj-1'), isNull);
    },
  );
}
