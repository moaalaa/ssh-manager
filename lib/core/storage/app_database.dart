import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Single-row non-secret App Lock configuration table (`id = 1`).
class AppLockConfigs extends Table {
  IntColumn get id => integer()();
  BoolColumn get isConfigured => boolean().withDefault(const Constant(false))();
  BoolColumn get biometricEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get timeoutValue => text()();
  IntColumn get failedAttempts => integer().withDefault(const Constant(0))();
  IntColumn get lockoutUntilEpochMs => integer().nullable()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Non-sensitive SSH Key Library metadata (key bytes & passphrases stay in
/// platform secure storage / AES-GCM wrapped files, ADR-0009).
class SshKeyMetadataEntries extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get fingerprint => text()();
  TextColumn get keyTypeValue => text()();
  BoolColumn get hasPassphrase =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get passphraseSaved =>
      boolean().withDefault(const Constant(false))();
  TextColumn get storageModeValue => text()();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Sanitized local diagnostic logs only.
class DiagnosticEntries extends Table {
  TextColumn get id => text()();
  TextColumn get levelValue => text()();
  TextColumn get category => text()();
  TextColumn get message => text()();
  IntColumn get createdAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Versioned local relational database for SSH Manager (ADR-0008).
///
/// Schema v1 holds Stage 2 foundation tables only (no Server/Project tables,
/// zero secret columns, and zero Phase B / SFTP tables).
@DriftDatabase(
  tables: <Type>[AppLockConfigs, SshKeyMetadataEntries, DiagnosticEntries],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.defaults() : super(driftDatabase(name: 'ssh_manager'));

  static const int currentSchemaVersion = 1;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      // Explicit step-by-step schema migrations are added here when
      // schemaVersion increments in later stages (Stage 3+).
      if (from < 1) {
        await migrator.createAll();
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
