import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/features/shortcuts/data/drift_global_shortcut_repository.dart';
import 'package:ssh_manager/features/shortcuts/domain/global_shortcut.dart';
import 'package:ssh_manager/features/terminal/data/drift_command_history_repository.dart';

void main() {
  test(
    'migrates real SQLite database from v4 to v5 and supports cascades',
    () async {
      final raw = sqlite.sqlite3.openInMemory();
      raw.execute('PRAGMA foreign_keys = ON;');
      raw.execute('''
      CREATE TABLE servers (
        id TEXT PRIMARY KEY NOT NULL,
        name TEXT NOT NULL,
        host TEXT NOT NULL,
        port INTEGER NOT NULL,
        username TEXT NOT NULL,
        auth_method_value TEXT NOT NULL,
        ssh_key_id TEXT,
        group_id TEXT,
        created_at_epoch_ms INTEGER NOT NULL,
        updated_at_epoch_ms INTEGER NOT NULL
      );
      CREATE TABLE projects (
        id TEXT PRIMARY KEY NOT NULL,
        server_id TEXT NOT NULL REFERENCES servers(id) ON DELETE CASCADE,
        name TEXT NOT NULL,
        remote_path TEXT NOT NULL,
        project_type_value TEXT NOT NULL,
        ssh_key_id TEXT,
        connection_behavior_value TEXT NOT NULL,
        notify_on_command_complete INTEGER NOT NULL DEFAULT 1,
        created_at_epoch_ms INTEGER NOT NULL,
        updated_at_epoch_ms INTEGER NOT NULL
      );
      CREATE TABLE terminal_tabs (
        id TEXT PRIMARY KEY NOT NULL,
        project_id TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
        name TEXT NOT NULL,
        sort_order INTEGER NOT NULL,
        current_path TEXT NOT NULL,
        font_size REAL,
        max_scrollback_lines INTEGER,
        is_active INTEGER NOT NULL DEFAULT 0,
        created_at_epoch_ms INTEGER NOT NULL,
        updated_at_epoch_ms INTEGER NOT NULL
      );
      INSERT INTO servers VALUES ('s1', 'Srv', '10.0.0.1', 22, 'u', 'password', NULL, NULL, 1, 1);
      INSERT INTO projects VALUES ('p1', 's1', 'App', '/var/www/app', 'laravel', NULL, 'manual', 1, 1, 1);
      PRAGMA user_version = 4;
    ''');

      final db = AppDatabase(NativeDatabase.opened(raw));
      addTearDown(db.close);

      final shortcutRepo = DriftGlobalShortcutRepository(db);
      final historyRepo = DriftCommandHistoryRepository(db);
      final now = DateTime.utc(2026, 12, 31);

      await shortcutRepo.upsertGroup(
        GlobalShortcutGroup(
          id: 'g1',
          name: 'Git',
          sortOrder: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await shortcutRepo.upsertShortcut(
        GlobalShortcut(
          id: 'sc1',
          groupId: 'g1',
          name: 'Status',
          command: 'git status',
          isFavorite: true,
          sortOrder: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await historyRepo.record(
        id: 'h1',
        projectId: 'p1',
        command: 'ls -la',
        createdAt: now,
      );

      expect(
        (await shortcutRepo.listGroupsWithShortcuts()).single.shortcuts,
        hasLength(1),
      );
      expect(await historyRepo.listForProject('p1'), hasLength(1));

      // Deleting group cascades its global shortcuts.
      await shortcutRepo.deleteGroup('g1');
      expect(await shortcutRepo.listGroupsWithShortcuts(), isEmpty);

      // Deleting project cascades its command history.
      await db.customStatement("DELETE FROM projects WHERE id = 'p1'");
      expect(await historyRepo.listForProject('p1'), isEmpty);
    },
  );
}
