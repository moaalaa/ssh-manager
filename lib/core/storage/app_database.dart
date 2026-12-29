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

/// User-defined Server Groups (e.g., Production, Development, Personal).
@DataClassName('ServerGroupRow')
class ServerGroups extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().unique()();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Non-secret SSH Server configuration records (schema v2).
///
/// Server passwords are NEVER stored in SQLite; they live strictly in
/// platform secure storage under `server_password_<serverId>` (ADR-0009).
@DataClassName('ServerRow')
class Servers extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get host => text()();
  IntColumn get port => integer()();
  TextColumn get username => text()();
  TextColumn get authMethodValue => text()();
  TextColumn get sshKeyId => text().nullable().references(
    SshKeyMetadataEntries,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get groupId => text().nullable().references(
    ServerGroups,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Flexible user-defined tags for Servers.
@DataClassName('ServerTagRow')
class ServerTags extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().unique()();
  IntColumn get createdAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Many-to-many join table between [Servers] and [ServerTags].
@DataClassName('ServerTagLinkRow')
class ServerTagLinks extends Table {
  TextColumn get serverId =>
      text().references(Servers, #id, onDelete: KeyAction.cascade)();
  TextColumn get tagId =>
      text().references(ServerTags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{serverId, tagId};
}

/// Locally pinned SSH host key fingerprints keyed by normalized `host:port`.
@DataClassName('TrustedHostFingerprintRow')
class TrustedHostFingerprints extends Table {
  TextColumn get hostKey => text()();
  TextColumn get host => text()();
  IntColumn get port => integer()();
  TextColumn get keyType => text()();
  TextColumn get fingerprint => text()();
  IntColumn get trustedAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{hostKey};
}

/// Versioned local relational database for SSH Manager (ADR-0008).
///
/// - Schema v1 (Stage 2): `AppLockConfigs`, `SshKeyMetadataEntries`,
///   `DiagnosticEntries`.
/// - Schema v2 (Stage 3): `ServerGroups`, `Servers`, `ServerTags`,
///   `ServerTagLinks`, `TrustedHostFingerprints`.
///
/// Contains zero secret columns and zero Phase B / SFTP tables.
@DriftDatabase(
  tables: <Type>[
    AppLockConfigs,
    SshKeyMetadataEntries,
    DiagnosticEntries,
    ServerGroups,
    Servers,
    ServerTags,
    ServerTagLinks,
    TrustedHostFingerprints,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.defaults() : super(driftDatabase(name: 'ssh_manager'));

  static const int currentSchemaVersion = 2;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 1) {
        await migrator.createAll();
        return;
      }
      if (from < 2) {
        await migrator.createTable(serverGroups);
        await migrator.createTable(servers);
        await migrator.createTable(serverTags);
        await migrator.createTable(serverTagLinks);
        await migrator.createTable(trustedHostFingerprints);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
