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
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/servers/domain/server_group.dart';
import 'package:ssh_manager/features/servers/domain/server_tag.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ssh_manager_v1_v2_');
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'migrates real SQLite v1 file to v2 preserving v1 rows and enforcing FKs',
    () async {
      final dbFile = File(p.join(tempDir.path, 'ssh_manager.sqlite'));

      // Seed an authentic schema v1 SQLite database before opening AppDatabase.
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
      ''');
      raw.execute('''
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
      ''');
      raw.execute('''
        CREATE TABLE diagnostic_entries (
          id TEXT NOT NULL PRIMARY KEY,
          level_value TEXT NOT NULL,
          category TEXT NOT NULL,
          message TEXT NOT NULL,
          created_at_epoch_ms INTEGER NOT NULL
        );
      ''');
      raw.execute('''
        INSERT INTO app_lock_configs (id, is_configured, biometric_enabled, timeout_value, failed_attempts, updated_at_epoch_ms)
        VALUES (1, 1, 1, '5_minutes', 0, 1700000000000);
      ''');
      raw.execute('''
        INSERT INTO ssh_key_metadata_entries (id, name, fingerprint, key_type_value, has_passphrase, passphrase_saved, storage_mode_value, created_at_epoch_ms, updated_at_epoch_ms)
        VALUES ('key-v1', 'Legacy Key', 'SHA256:LEGACY', 'ed25519', 0, 0, 'secure_store', 1700000000000, 1700000000000);
      ''');
      raw.execute('''
        INSERT INTO diagnostic_entries (id, level_value, category, message, created_at_epoch_ms)
        VALUES ('diag-1', 'info', 'boot', 'App booted', 1700000000000);
      ''');
      raw.execute('PRAGMA user_version = 1;');
      raw.close();

      // Open via Drift v2 — must run onUpgrade(1 -> 2).
      final db = AppDatabase(NativeDatabase(dbFile));
      addTearDown(db.close);

      final lockConfig = await DriftAppLockConfigRepository(db).load();
      expect(lockConfig, isNotNull);
      expect(lockConfig!.isConfigured, isTrue);
      expect(lockConfig.biometricEnabled, isTrue);

      final keyRepo = DriftSshKeyMetadataRepository(db);
      final legacyKey = await keyRepo.getById('key-v1');
      expect(legacyKey?.name, 'Legacy Key');

      final diagRows = await db
          .customSelect('SELECT * FROM diagnostic_entries')
          .get();
      expect(diagRows, hasLength(1));

      // Verify FK SET NULL on group/key delete and CASCADE on tag link delete.
      final now = DateTime.utc(2026, 12, 29);
      final serverRepo = DriftServerRepository(db);
      await serverRepo.upsertGroup(
        ServerGroup(id: 'grp-1', name: 'Prod', createdAt: now, updatedAt: now),
      );
      await serverRepo.upsertTag(
        ServerTag(id: 'tag-1', name: 'Ubuntu', createdAt: now),
      );
      await serverRepo.upsertServer(
        Server(
          id: 'srv-1',
          name: 'Web 1',
          host: '10.0.0.10',
          port: 22,
          username: 'deploy',
          authMethod: AuthMethod.privateKey,
          sshKeyId: 'key-v1',
          groupId: 'grp-1',
          tagIds: const <String>['tag-1'],
          createdAt: now,
          updatedAt: now,
        ),
      );

      // Delete group -> server survives with groupId == null.
      await serverRepo.deleteGroup('grp-1');
      final afterGroupDelete = await serverRepo.getServerById('srv-1');
      expect(afterGroupDelete, isNotNull);
      expect(afterGroupDelete!.groupId, isNull);
      expect(afterGroupDelete.sshKeyId, 'key-v1');
      expect(afterGroupDelete.tagIds, const <String>['tag-1']);

      // Delete key -> server survives with sshKeyId == null.
      await keyRepo.delete('key-v1');
      final afterKeyDelete = await serverRepo.getServerById('srv-1');
      expect(afterKeyDelete!.sshKeyId, isNull);

      // Delete server -> tag links cascade away.
      await serverRepo.deleteServer('srv-1');
      final remainingLinks = await db
          .customSelect('SELECT * FROM server_tag_links')
          .get();
      expect(remainingLinks, isEmpty);
    },
  );
}
