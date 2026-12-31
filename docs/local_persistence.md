# Local Persistence (Drift)

- **Version added:** v0.1.0
- **Status:** active

## Summary

Provides SSH Manager's versioned, backwards-compatible local relational database using Drift (`ADR-0008`). Schema v1 persists strictly non-sensitive Stage 2 foundation data: App Lock configuration, shared SSH Key Library metadata, and redacted diagnostic logs.

## Input

- **App Lock configuration (`AppLockConfig`):** `isConfigured`, `biometricEnabled`, `timeout` (`AppLockTimeout.value`), `failedAttempts`, `lockoutUntil` (UTC epoch ms), `updatedAt`.
- **SSH key metadata (`SshKeyMetadata`):** `id`, `name`, `fingerprint`, `keyType` (`SshKeyType.value`), `hasPassphrase`, `passphraseSaved`, `storageMode` (`KeyStorageMode.value`), `createdAt`, `updatedAt`.
- **Diagnostic entries:** `level` (`LogLevel.value`), `category`, `message` (unconditionally scrubbed via `SecretRedactor.redact` before insert), timestamp.
- **Database executor:** `AppDatabase.defaults()` (via `drift_flutter` `driftDatabase(name: 'ssh_manager')`) in production, or `NativeDatabase.memory()` in automated tests.

## Output

- Persisted SQLite tables (`app_lock_configs`, `ssh_key_metadata_entries`, `diagnostic_entries`) with `PRAGMA foreign_keys = ON`.
- Typed immutable Dart domain models (`const`, `final`, `copyWith`, `fromJson`/`toJson`, `==`/`hashCode`).
- Zero secret columns in SQLite (verified by automated schema inspection test).

## Flow

1. Feature services or Riverpod providers call pure-Dart repository interfaces (`AppLockConfigRepository`, `SshKeyMetadataRepository`, `DiagnosticRepository`).
2. Drift repository implementations (`DriftAppLockConfigRepository`, `DriftSshKeyMetadataRepository`, `DriftDiagnosticRepository`) map domain models/enums (by explicit string `value`, never `.index`) to generated Drift companions/rows.
3. `DriftDiagnosticRepository.record(...)` runs `SecretRedactor.redact` on both `category` and `message` prior to SQLite insertion.
4. `AppDatabase.migration` handles `onCreate`, `onUpgrade` step hooks, and `PRAGMA foreign_keys = ON` in `beforeOpen`.

## Files

- `lib/core/storage/app_database.dart` - Drift schema v1 definition, constructors, and `MigrationStrategy`.
- `lib/core/storage/app_database.g.dart` - Generated Drift database code (scoped strictly to DB layer via `drift_dev`).
- `lib/core/storage/models/app_lock_timeout.dart` - `AppLockTimeout` enhanced enum persisted by explicit string `value`.
- `lib/core/storage/models/app_lock_config.dart` - Immutable non-secret `AppLockConfig` model.
- `lib/core/storage/models/ssh_key_metadata.dart` - `SshKeyType` enhanced enum and immutable `SshKeyMetadata` model.
- `lib/core/storage/app_lock_config_repository.dart` - `AppLockConfigRepository` interface and Drift implementation.
- `lib/core/storage/ssh_key_metadata_repository.dart` - `SshKeyMetadataRepository` interface and Drift implementation.
- `lib/core/storage/drift_diagnostic_repository.dart` - Redacting Drift implementation of `DiagnosticRepository`.
- `lib/core/logging/redacting_logger.dart` - `LogLevel`, `SecretRedactor`, `DiagnosticEntry`, and `DiagnosticRepository`.
- `lib/core/time/clock.dart` - Injectable `Clock` interface and `SystemClock`.

## What it touches

- `pubspec.yaml` / `pubspec.lock` (`drift`, `drift_flutter`, dev `drift_dev`, `build_runner`; `sqlite3_flutter_libs` is pulled transitively by `drift_flutter` `0.3.1`).
- App-private SQLite file (`ssh_manager`).
- Domain/data imports hide Drift's generated row classes `AppLockConfig` and `DiagnosticEntry` so pure-Dart models stay the single public contract.
- Does **not** store passwords, private keys, passphrases, PIN hashes, server/project entities, or Phase B/SFTP tables.

## Tests

- `test/core/storage/app_database_test.dart` - Verifies `schemaVersion == 1`, `PRAGMA foreign_keys = ON`, zero secret columns in SQLite, `onUpgrade` hook, enum round-trips and unknown-value `FormatException`, repo CRUD, and diagnostic secret redaction.
- `test/core/logging/redacting_logger_test.dart` - Verifies `LogLevel`, `DiagnosticEntry` JSON round-trip, and `SecretRedactor` scrubbing of PEM/OpenSSH keys, passwords, passphrases, PINs, bearer tokens, and registered secret literals.

## Notes

- **Explicit `sqlite3_flutter_libs` omitted from `pubspec.yaml`:** `drift_flutter ^0.3.1` requires `sqlite3_flutter_libs ^0.6.0+eol` transitively, so declaring `^0.5.0` directly caused a solver conflict. Relying on `drift_flutter`'s transitive dependency resolves cleanly and passes `NativeDatabase.memory()` tests on Windows.
- **Stage 3+ migrations:** Increment `AppDatabase.currentSchemaVersion` and add explicit step-by-step branches inside `MigrationStrategy.onUpgrade` when Project, Template, Shortcut, Tab, and History tables land.
- **Changed in v0.1.0:** Stage 3 upgraded `AppDatabase.currentSchemaVersion` from `1` to `2` with explicit `onUpgrade` migration adding `server_groups`, `servers`, `server_tags`, `server_tag_links`, and `trusted_host_fingerprints` (all using `@DataClassName('*Row')` suffixes, zero secret columns, `ON DELETE SET NULL` for `servers.group_id` and `servers.ssh_key_id`, and `ON DELETE CASCADE` for `server_tag_links`). Verified by `test/core/storage/app_database_migration_v2_test.dart`.
- **Changed in v0.1.0:** Stage 4 upgraded `AppDatabase.currentSchemaVersion` from `2` to `3` with explicit `onUpgrade` migration adding `projects`, `project_notes`, `project_shortcut_groups`, `project_shortcuts`, `project_templates`, `template_shortcut_groups`, and `template_shortcuts` (zero secret columns; deleting a Project never deletes its Server; deleting a Server cascades its Projects; deleting a Key sets `projects.ssh_key_id = NULL`). Verified by `test/core/storage/app_database_migration_v3_test.dart`.
- **Changed in v0.1.0:** Stage 6 upgraded `AppDatabase.currentSchemaVersion` from `3` to `4` with explicit `onUpgrade` migration adding `terminal_tabs` (metadata only — zero output or shell process state; `ON DELETE CASCADE` on `projects.id`). Verified by `test/core/storage/app_database_migration_v4_test.dart`.
- **Changed in v0.1.0:** Stage 7 upgraded `AppDatabase.currentSchemaVersion` from `4` to `5` with explicit `onUpgrade` migration adding `global_shortcut_groups`, `global_shortcuts`, and `project_command_history_entries` (19 total tables, zero secret columns, `ON DELETE CASCADE` on groups/projects). Verified by `test/core/storage/app_database_migration_v5_test.dart`.
