# ADR-0008: Local Relational Database — Drift

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** **Stage 2+** *(do NOT add packages or schemas in Stage 1)*
- **Related Decisions / Docs:** `SSHM-03`, [`.ai/guidelines/database_conventions.md`](../../../.ai/guidelines/database_conventions.md), [ADR-0007](0007-preferences-boundary-and-testing-foundation.md), [ADR-0009](0009-security-storage-app-lock-and-backup-crypto.md)

## Context

SSH Manager is a local-first app with strongly relational configuration data: Servers, ServerGroups, ServerTags (many-to-many), Projects (owned by Servers, referencing SSH Key metadata), ProjectTemplates, ShortcutGroups, Shortcuts, ShortcutVariables, TerminalTab metadata, TrustedHostFingerprints, Project Command History, and sanitized DiagnosticEntries.

These entities require:
- Referential integrity (e.g., deleting a Project never deletes its Server; inspecting key usage before deleting an SSH key).
- Versioned, backwards-compatible schema migrations tested across app upgrades.
- Reactive query streams for list/detail UI wired cleanly into Riverpod.
- Fast unit testing with in-memory SQLite without Android emulators.

## Decision

1. **Adopt Drift** (`drift`, `drift_flutter`, `sqlite3_flutter_libs`; `^2.35.x` range verified at Stage 2 start) as the local relational database engine starting in **Stage 2**.
2. **Scope `drift_dev` / `build_runner` code generation strictly to the database layer.** This does not change [ADR-0001](0001-state-management-riverpod.md)'s decision against Riverpod code generation.
3. **Use explicit schema snapshots & step-by-step migrations** (`MigrationStrategy` + exported schema JSON snapshots + automated upgrade tests) per `.ai/guidelines/database_conventions.md`.
4. **Persist enums exclusively by explicit stable string `value`** (never `.index`), and keep domain models pure Dart, decoupled from generated Drift row classes via repository mappers.
5. **No secrets in Drift:** Passwords, private keys, passphrases, and PIN hashes MUST NEVER be stored in SQLite tables (owned exclusively by [ADR-0009](0009-security-storage-app-lock-and-backup-crypto.md)). Drift stores only non-sensitive metadata and opaque key references.
6. **Lightweight UI prefs separation:** Non-secret UI preferences (`AppLocale`, `AppThemePreference`, `TerminalThemeId`) remain handled cleanly by `shared_preferences` behind `AppPreferencesRepository` ([ADR-0007](0007-preferences-boundary-and-testing-foundation.md)).

## Alternatives Considered

- **`sqflite`:** Zero code generation, but relies on untyped raw SQL strings, manual `Map<String, dynamic>` parsing, manual `JOIN` assembly, manual `onUpgrade` SQL scripts without compile-time schema verification, and no built-in reactive `.watch()` streams.

## Consequences & Trade-offs

- **Positive:**
  - Compile-time checked SQL/queries, foreign keys, DAOs, and `.watch()` streams that pair cleanly with Riverpod `StreamProvider`.
  - Best-in-class versioned schema migration tooling and in-memory unit-test support.
- **Negative / Risks:**
  - Introduces `build_runner` + `drift_dev` in Stage 2 (strictly scoped to DB tables/DAOs/snapshots).
  - Requires keeping domain models mapped cleanly instead of leaking Drift row types into UI/domain.

## Verification / Implementation Notes

- **Do NOT add `drift`, `drift_flutter`, `sqlite3_flutter_libs`, or `drift_dev` in Stage 1.**
- In Stage 2, define initial schema v1, export snapshot, and add migration + round-trip + foreign-key + invalid-enum tests using in-memory `NativeDatabase.memory()`.
