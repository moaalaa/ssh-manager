import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/terminal/data/drift_terminal_tab_repository.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_tab.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ssh_manager_v3_v4_');
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('migrates real SQLite v3 file to v4 preserving rows and cascading tab deletes', () async {
    final dbFile = File(p.join(tempDir.path, 'ssh_manager_v3.sqlite'));
    final raw = sqlite3.open(dbFile.path);
    raw.execute('''
        CREATE TABLE app_lock_configs (id INTEGER PRIMARY KEY, is_configured INTEGER NOT NULL DEFAULT 0, biometric_enabled INTEGER NOT NULL DEFAULT 0, timeout_value TEXT NOT NULL, failed_attempts INTEGER NOT NULL DEFAULT 0, lockout_until_epoch_ms INTEGER, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE ssh_key_metadata_entries (id TEXT PRIMARY KEY, name TEXT NOT NULL, fingerprint TEXT NOT NULL, key_type_value TEXT NOT NULL, has_passphrase INTEGER NOT NULL DEFAULT 0, passphrase_saved INTEGER NOT NULL DEFAULT 0, storage_mode_value TEXT NOT NULL, created_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE diagnostic_entries (id TEXT PRIMARY KEY, level_value TEXT NOT NULL, category TEXT NOT NULL, message TEXT NOT NULL, created_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE server_groups (id TEXT PRIMARY KEY, name TEXT NOT NULL UNIQUE, created_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE servers (id TEXT PRIMARY KEY, name TEXT NOT NULL, host TEXT NOT NULL, port INTEGER NOT NULL, username TEXT NOT NULL, auth_method_value TEXT NOT NULL, ssh_key_id TEXT REFERENCES ssh_key_metadata_entries(id) ON DELETE SET NULL, group_id TEXT REFERENCES server_groups(id) ON DELETE SET NULL, created_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE server_tags (id TEXT PRIMARY KEY, name TEXT NOT NULL UNIQUE, created_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE server_tag_links (server_id TEXT NOT NULL REFERENCES servers(id) ON DELETE CASCADE, tag_id TEXT NOT NULL REFERENCES server_tags(id) ON DELETE CASCADE, PRIMARY KEY (server_id, tag_id));
        CREATE TABLE trusted_host_fingerprints (host_key TEXT PRIMARY KEY, host TEXT NOT NULL, port INTEGER NOT NULL, key_type TEXT NOT NULL, fingerprint TEXT NOT NULL, trusted_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE projects (id TEXT PRIMARY KEY, server_id TEXT NOT NULL REFERENCES servers(id) ON DELETE CASCADE, name TEXT NOT NULL, remote_path TEXT NOT NULL, project_type_value TEXT NOT NULL, ssh_key_id TEXT REFERENCES ssh_key_metadata_entries(id) ON DELETE SET NULL, connection_behavior_value TEXT NOT NULL, notify_on_command_complete INTEGER NOT NULL DEFAULT 1, created_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE project_notes (project_id TEXT PRIMARY KEY REFERENCES projects(id) ON DELETE CASCADE, content TEXT NOT NULL DEFAULT '', updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE project_shortcut_groups (id TEXT PRIMARY KEY, project_id TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE, name TEXT NOT NULL, sort_order INTEGER NOT NULL, created_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE project_shortcuts (id TEXT PRIMARY KEY, project_id TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE, group_id TEXT NOT NULL REFERENCES project_shortcut_groups(id) ON DELETE CASCADE, name TEXT NOT NULL, command TEXT NOT NULL, is_favorite INTEGER NOT NULL DEFAULT 0, sort_order INTEGER NOT NULL, created_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE project_templates (id TEXT PRIMARY KEY, name TEXT NOT NULL, project_type_value TEXT NOT NULL, description TEXT NOT NULL DEFAULT '', created_at_epoch_ms INTEGER NOT NULL, updated_at_epoch_ms INTEGER NOT NULL);
        CREATE TABLE template_shortcut_groups (id TEXT PRIMARY KEY, template_id TEXT NOT NULL REFERENCES project_templates(id) ON DELETE CASCADE, name TEXT NOT NULL, sort_order INTEGER NOT NULL);
        CREATE TABLE template_shortcuts (id TEXT PRIMARY KEY, template_id TEXT NOT NULL REFERENCES project_templates(id) ON DELETE CASCADE, group_id TEXT NOT NULL REFERENCES template_shortcut_groups(id) ON DELETE CASCADE, name TEXT NOT NULL, command TEXT NOT NULL, sort_order INTEGER NOT NULL);

        INSERT INTO servers (id, name, host, port, username, auth_method_value, created_at_epoch_ms, updated_at_epoch_ms)
        VALUES ('srv-1', 'Core', '10.0.0.1', 22, 'deploy', 'password', 1700000000000, 1700000000000);
        INSERT INTO projects (id, server_id, name, remote_path, project_type_value, connection_behavior_value, notify_on_command_complete, created_at_epoch_ms, updated_at_epoch_ms)
        VALUES ('prj-1', 'srv-1', 'App', '/var/www/app', 'laravel', 'manual', 1, 1700000000000, 1700000000000);
        PRAGMA user_version = 3;
      ''');
    raw.close();

    final db = AppDatabase(NativeDatabase(dbFile));
    addTearDown(db.close);

    expect(
      (await DriftServerRepository(db).getServerById('srv-1'))?.name,
      'Core',
    );
    expect(
      (await DriftProjectRepository(db).getProjectById('prj-1'))?.name,
      'App',
    );

    final tabRepo = DriftTerminalTabRepository(db);
    final now = DateTime.utc(2026, 12, 30);
    final tab = TerminalTab(
      id: 'tab-1',
      projectId: 'prj-1',
      name: 'Terminal 1',
      sortOrder: 0,
      currentPath: '/var/www/app',
      fontSize: 15,
      maxScrollbackLines: 8000,
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );
    expect(TerminalTab.fromJson(tab.toJson()), tab);

    await tabRepo.upsertTab(tab);
    expect(await tabRepo.listTabsForProject('prj-1'), <TerminalTab>[tab]);

    // Deleting owning project cascades terminal_tabs cleanly.
    await DriftProjectRepository(db).deleteProject('prj-1');
    expect(await tabRepo.listTabsForProject('prj-1'), isEmpty);
  });
}
