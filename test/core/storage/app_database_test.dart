import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/logging/redacting_logger.dart';
import 'package:ssh_manager/core/security/key_material_store.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/app_lock_config_repository.dart';
import 'package:ssh_manager/core/storage/drift_diagnostic_repository.dart';
import 'package:ssh_manager/core/storage/models/app_lock_config.dart';
import 'package:ssh_manager/core/storage/models/app_lock_timeout.dart';
import 'package:ssh_manager/core/storage/models/ssh_key_metadata.dart';
import 'package:ssh_manager/core/storage/ssh_key_metadata_repository.dart';

import '../../helpers/fake_clock.dart';

void main() {
  late AppDatabase db;
  late FakeClock clock;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    clock = FakeClock(DateTime.utc(2026, 12, 29, 10, 0, 0));
  });

  tearDown(() async {
    await db.close();
  });

  group('AppDatabase schema & pragmas', () {
    test('uses schemaVersion 3 and enables PRAGMA foreign_keys', () async {
      expect(db.schemaVersion, 3);
      final row = await db.customSelect('PRAGMA foreign_keys').getSingle();
      expect(row.read<int>('foreign_keys'), 1);
    });

    test(
      'contains no secret columns across all schema v1, v2, and v3 tables',
      () async {
        final allowedMetadataFlags = <String>{
          'has_passphrase',
          'passphrase_saved',
        };
        const tablesToCheck = <String>[
          'app_lock_configs',
          'ssh_key_metadata_entries',
          'diagnostic_entries',
          'server_groups',
          'servers',
          'server_tags',
          'server_tag_links',
          'trusted_host_fingerprints',
          'projects',
          'project_notes',
          'project_shortcut_groups',
          'project_shortcuts',
          'project_templates',
          'template_shortcut_groups',
          'template_shortcuts',
        ];
        for (final table in tablesToCheck) {
          final cols =
              (await db.customSelect('PRAGMA table_info($table)').get())
                  .map((r) => r.read<String>('name').toLowerCase())
                  .toList();
          expect(cols, isNotEmpty, reason: 'Expected table $table to exist');
          for (final forbidden in <String>[
            'password',
            'passphrase',
            'private_key',
            'privatekey',
            'pin',
            'hash',
            'secret',
            'token',
          ]) {
            expect(
              cols.any(
                (c) =>
                    !allowedMetadataFlags.contains(c) && c.contains(forbidden),
              ),
              isFalse,
              reason:
                  'Unexpected secret-like column in $table for "$forbidden"',
            );
          }
        }
      },
    );

    test(
      'onUpgrade from v0 creates all v1, v2, and v3 tables cleanly',
      () async {
        final migrator = db.createMigrator();
        await db.migration.onUpgrade(migrator, 0, 3);
        final tables =
            (await db
                    .customSelect(
                      "SELECT name FROM sqlite_master WHERE type='table'",
                    )
                    .get())
                .map((r) => r.read<String>('name'))
                .toSet();
        expect(
          tables,
          containsAll(<String>[
            'app_lock_configs',
            'ssh_key_metadata_entries',
            'diagnostic_entries',
            'server_groups',
            'servers',
            'server_tags',
            'server_tag_links',
            'trusted_host_fingerprints',
            'projects',
            'project_notes',
            'project_shortcut_groups',
            'project_shortcuts',
            'project_templates',
            'template_shortcut_groups',
            'template_shortcuts',
          ]),
        );
      },
    );
  });

  group('AppLockTimeout & AppLockConfig', () {
    test(
      'enum values round-trip via stable strings and reject unknown values',
      () {
        for (final timeout in AppLockTimeout.values) {
          expect(AppLockTimeout.fromValue(timeout.value), timeout);
        }
        expect(
          () => AppLockTimeout.fromValue('2_hours'),
          throwsFormatException,
        );
      },
    );

    test('JSON round-trip and repository save/load work accurately', () async {
      final repo = DriftAppLockConfigRepository(db);
      expect(await repo.load(), isNull);

      final config = AppLockConfig(
        isConfigured: true,
        biometricEnabled: true,
        timeout: AppLockTimeout.fiveMinutes,
        failedAttempts: 2,
        lockoutUntil: clock.now().add(const Duration(seconds: 30)),
        updatedAt: clock.now(),
      );

      expect(AppLockConfig.fromJson(config.toJson()), config);

      await repo.save(config);
      expect(await repo.load(), config);
    });
  });

  group('SshKeyMetadataRepository', () {
    test('enum values round-trip and reject unknown values', () {
      for (final type in SshKeyType.values) {
        expect(SshKeyType.fromValue(type.value), type);
      }
      for (final mode in KeyStorageMode.values) {
        expect(KeyStorageMode.fromValue(mode.value), mode);
      }
      expect(() => SshKeyType.fromValue('dsa'), throwsFormatException);
      expect(() => KeyStorageMode.fromValue('plain'), throwsFormatException);
    });

    test('supports upsert, listAll, getById, and delete', () async {
      final repo = DriftSshKeyMetadataRepository(db);
      final meta = SshKeyMetadata(
        id: 'key-1',
        name: 'Work Ed25519',
        fingerprint: 'SHA256:abc123',
        keyType: SshKeyType.ed25519,
        hasPassphrase: true,
        passphraseSaved: true,
        storageMode: KeyStorageMode.secureStore,
        createdAt: clock.now(),
        updatedAt: clock.now(),
      );

      expect(SshKeyMetadata.fromJson(meta.toJson()), meta);

      await repo.upsert(meta);
      expect(await repo.getById('key-1'), meta);
      expect(await repo.listAll(), <SshKeyMetadata>[meta]);

      await repo.delete('key-1');
      expect(await repo.getById('key-1'), isNull);
    });
  });

  group('DriftDiagnosticRepository', () {
    test('redacts secrets before persisting into SQLite', () async {
      final redactor = SecretRedactor(<String>['UltraSecretValue!']);
      final repo = DriftDiagnosticRepository(
        database: db,
        redactor: redactor,
        clock: clock,
      );

      await repo.record(
        level: LogLevel.error,
        category: 'ssh_auth',
        message:
            'Failed password=MyPassword123 UltraSecretValue! '
            '-----BEGIN OPENSSH PRIVATE KEY-----\nAAAAB3Nza\n'
            '-----END OPENSSH PRIVATE KEY-----',
      );

      final entries = await repo.listRecent();
      expect(entries, hasLength(1));
      final msg = entries.single.message;
      expect(msg, isNot(contains('MyPassword123')));
      expect(msg, isNot(contains('UltraSecretValue!')));
      expect(msg, isNot(contains('AAAAB3Nza')));
      expect(msg, contains('[REDACTED]'));
      expect(msg, contains('[REDACTED_PRIVATE_KEY]'));

      await repo.clear();
      expect(await repo.listRecent(), isEmpty);
    });
  });
}
