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

/// Non-secret Project records owned by a Server (schema v3).
@DataClassName('ProjectRow')
class Projects extends Table {
  TextColumn get id => text()();
  TextColumn get serverId =>
      text().references(Servers, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get remotePath => text()();
  TextColumn get projectTypeValue => text()();
  TextColumn get sshKeyId => text().nullable().references(
    SshKeyMetadataEntries,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get connectionBehaviorValue => text()();
  BoolColumn get notifyOnCommandComplete =>
      boolean().withDefault(const Constant(true))();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Separately persisted plain-text Project Notes (schema v3).
@DataClassName('ProjectNoteRow')
class ProjectNotes extends Table {
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get content => text().withDefault(const Constant(''))();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{projectId};
}

/// Project-specific Shortcut Groups (schema v3).
@DataClassName('ProjectShortcutGroupRow')
class ProjectShortcutGroups extends Table {
  TextColumn get id => text()();
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer()();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Project-specific command Shortcuts (schema v3).
@DataClassName('ProjectShortcutRow')
class ProjectShortcuts extends Table {
  TextColumn get id => text()();
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get groupId => text().references(
    ProjectShortcutGroups,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get name => text()();
  TextColumn get command => text()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer()();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// User-defined secret-free Project Templates (schema v3).
@DataClassName('ProjectTemplateRow')
class ProjectTemplates extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get projectTypeValue => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Shortcut Groups inside a custom Project Template (schema v3).
@DataClassName('TemplateShortcutGroupRow')
class TemplateShortcutGroups extends Table {
  TextColumn get id => text()();
  TextColumn get templateId =>
      text().references(ProjectTemplates, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Shortcut items inside a custom Project Template (schema v3).
@DataClassName('TemplateShortcutRow')
class TemplateShortcuts extends Table {
  TextColumn get id => text()();
  TextColumn get templateId =>
      text().references(ProjectTemplates, #id, onDelete: KeyAction.cascade)();
  TextColumn get groupId => text().references(
    TemplateShortcutGroups,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get name => text()();
  TextColumn get command => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Persisted non-secret Terminal Tab metadata per Project (schema v4).
///
/// Terminal output and live shell process state are NEVER persisted here.
@DataClassName('TerminalTabRow')
class TerminalTabs extends Table {
  TextColumn get id => text()();
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer()();
  TextColumn get currentPath => text()();
  RealColumn get fontSize => real().nullable()();
  IntColumn get maxScrollbackLines => integer().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Global Shortcut Groups reusable across all Projects (schema v5).
@DataClassName('GlobalShortcutGroupRow')
class GlobalShortcutGroups extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer()();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Global single-command Shortcuts reusable across all Projects (schema v5).
@DataClassName('GlobalShortcutRow')
class GlobalShortcuts extends Table {
  TextColumn get id => text()();
  TextColumn get groupId => text().references(
    GlobalShortcutGroups,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get name => text()();
  TextColumn get command => text()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer()();
  IntColumn get createdAtEpochMs => integer()();
  IntColumn get updatedAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Persistent Project-level insert-only Command History (schema v5, `SSHM-11`).
///
/// Separate from transient Terminal Output and excluded from Project duplication.
/// Capped at 500 entries per Project; never stores no-echo/password input.
@DataClassName('ProjectCommandHistoryRow')
class ProjectCommandHistoryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get projectId =>
      text().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get command => text()();
  IntColumn get createdAtEpochMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Versioned local relational database for SSH Manager (ADR-0008).
///
/// - Schema v1 (Stage 2): `AppLockConfigs`, `SshKeyMetadataEntries`,
///   `DiagnosticEntries`.
/// - Schema v2 (Stage 3): `ServerGroups`, `Servers`, `ServerTags`,
///   `ServerTagLinks`, `TrustedHostFingerprints`.
/// - Schema v3 (Stage 4): `Projects`, `ProjectNotes`, `ProjectShortcutGroups`,
///   `ProjectShortcuts`, `ProjectTemplates`, `TemplateShortcutGroups`,
///   `TemplateShortcuts`.
/// - Schema v4 (Stage 6): `TerminalTabs` (metadata only — zero output/process state).
/// - Schema v5 (Stage 7): `GlobalShortcutGroups`, `GlobalShortcuts`,
///   `ProjectCommandHistoryEntries` (insert-only, no secrets).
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
    Projects,
    ProjectNotes,
    ProjectShortcutGroups,
    ProjectShortcuts,
    ProjectTemplates,
    TemplateShortcutGroups,
    TemplateShortcuts,
    TerminalTabs,
    GlobalShortcutGroups,
    GlobalShortcuts,
    ProjectCommandHistoryEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.defaults() : super(driftDatabase(name: 'ssh_manager'));

  static const int currentSchemaVersion = 5;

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
      if (from < 3) {
        await migrator.createTable(projects);
        await migrator.createTable(projectNotes);
        await migrator.createTable(projectShortcutGroups);
        await migrator.createTable(projectShortcuts);
        await migrator.createTable(projectTemplates);
        await migrator.createTable(templateShortcutGroups);
        await migrator.createTable(templateShortcuts);
      }
      if (from < 4) {
        await migrator.createTable(terminalTabs);
      }
      if (from < 5) {
        await migrator.createTable(globalShortcutGroups);
        await migrator.createTable(globalShortcuts);
        await migrator.createTable(projectCommandHistoryEntries);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
