# ADR-0007: Stage 1 Preferences Persistence & Testing Foundation

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** Stage 1
- **Related Decisions / Docs:** `SSHM-03` *(structured relational DB in [ADR-0008](0008-local-database-drift.md))*, [`.ai/guidelines/feature_docs.md`](../../../.ai/guidelines/feature_docs.md), [`.ai/guidelines/database_conventions.md`](../../../.ai/guidelines/database_conventions.md), [ADR-0001](0001-state-management-riverpod.md), [ADR-0003](0003-localization-and-directionality.md), [ADR-0005](0005-ui-architecture-and-design-system.md), [ADR-0006](0006-code-organization-and-boundaries.md)

## Context

Stage 1 delivers working app-language switching (Arabic RTL / English LTR / System), app-theme switching (Light / Dark / System), and a terminal-theme preference contract (`Dark`, `Light`, `Dracula`, `Nord`, `One Dark`) that **survive cold app restarts immediately**, plus a fake-first testing foundation.

At the same time:
- Structured relational data (Servers, Projects, Templates, Shortcuts, Tabs, Command History) belongs strictly to Stage 2's Drift database ([ADR-0008](0008-local-database-drift.md)).
- Secrets (passwords, passphrases, private keys, PIN hashes) MUST NEVER enter `shared_preferences` or plain storage ([ADR-0009](0009-security-storage-app-lock-and-backup-crypto.md)).
- `.ai/guidelines/database_conventions.md` mandates Dart 3 enhanced enums persisted by explicit string `value` (never `.index`), immutable models (`const`, `final`, `copyWith`, `fromJson`/`toJson`), and automated tests covering round-trips and unknown values.
- Feature doc version source confirmed as **`v0.1.0`** (`pubspec.yaml` `version: 0.1.0+1`).

## Decision

1. **Add `shared_preferences: ^2.5.6` in Stage 1 for lightweight non-secret UI preferences only**, hidden behind a pure-Dart repository interface:
   - Pure-Dart `lib/core/preferences/` (zero Flutter, plugin, or Riverpod imports):
     - Immutable model **`AppPreferences`** with `const` constructor, `final` fields, `copyWith`, `fromJson`/`toJson`, and value equality (`operator ==` / `hashCode`, required by Riverpod 3 per `ADR-0001`).
     - Three Dart 3 enhanced enums persisted strictly by stable string `value` with `fromValue(String)` throwing `FormatException` on unknown values:
       - `AppLocale`: `system('system')`, `english('en')`, `arabic('ar')`
       - `AppThemePreference`: `system('system')`, `light('light')`, `dark('dark')`
       - `TerminalThemeId`: `dark('dark')`, `light('light')`, `dracula('dracula')`, `nord('nord')`, `oneDark('one_dark')`
     - Pure-Dart abstract repository interface **`AppPreferencesRepository`** (`Future<AppPreferences> load()`, `Future<void> save(AppPreferences preferences)`).
     - Versioned JSON/key schema (`schemaVersion: 1`) with safe defaults when optional keys are absent for forward-compatible upgrades.
   - Concrete adapter in `lib/app/preferences/shared_preferences_app_preferences_repository.dart`:
     - Uses `shared_preferences: ^2.5.6` (Android `minSdk 24`, satisfied with headroom by `minSdk = 29` in [ADR-0004](0004-minimum-android-sdk.md)).
     - Stores ONLY non-secret app UI preferences (`app_locale`, `app_theme`, `terminal_theme`, `prefs_schema_version`).
   - Riverpod wiring (`appPreferencesRepositoryProvider` and `appPreferencesControllerProvider` using `AsyncNotifier`) under `lib/app/bootstrap/`.
   - **Strict boundary:** Structured domain records go in Stage 2's Drift DB (`ADR-0008`). Secrets never enter `shared_preferences` (`ADR-0009`).
2. **Establish the fake-first testing foundation (`test/`):**
   - Mirror `lib/` under `test/` (`test/app/`, `test/core/`, `test/shared/`, `test/helpers/`).
   - Provide `test/helpers/in_memory_app_preferences_repository.dart` as the deterministic test fake (never shipped in `lib/`).
   - Provide `test/helpers/test_app.dart` wrapping `SshManagerApp` in `ProviderScope(overrides: [...])` with configurable initial `AppPreferences`, device `Locale`, and fake repositories.
   - Test `SharedPreferencesAppPreferencesRepository` directly using `SharedPreferences.setMockInitialValues(...)`.
   - Use Riverpod 3's `ProviderContainer.test` for pure Dart controller/provider unit tests.
   - Never depend on live SSH servers, real Android Keystore, or real device storage in unit/widget tests.
3. **Confirm Stage 1 documentation version:**
   - Use **`v0.1.0`** (from `pubspec.yaml` `0.1.0+1`) for `docs/app_foundation.md`.

## Alternatives Considered

- **In-memory repository only in Stage 1 (no `shared_preferences`):** Avoids adding a plugin in Stage 1, but causes language/theme selections to reset on every cold restart during early testing. Product Owner explicitly chose immediate cold-restart persistence via `shared_preferences`.
- **Bring Drift (`SSHM-03`) forward into Stage 1:** Prematurely pulls SQLite, `drift_dev`, and `build_runner` into Stage 1 before any relational product entities exist.

## Consequences & Trade-offs

- **Positive:**
  - Language (Arabic RTL / English LTR), App Theme (Light / Dark), and Terminal Theme persist across cold restarts from Stage 1 onward.
  - Pure-Dart `lib/core/preferences/` keeps domain logic decoupled from `shared_preferences` and Riverpod; swapping the backing store later touches only one adapter class.
  - Clean fake-injection testing pattern established for Stages 2–9.
- **Negative / Risks:**
  - Adds one lightweight platform plugin (`shared_preferences: ^2.5.6`) in Stage 1.
  - Guard against scope creep: developers must NOT dump Server/Project records or secrets into `shared_preferences` (strictly enforced by `ADR-0008` and `ADR-0009`).

## Verification / Implementation Notes

- Unit-test `AppLocale`, `AppThemePreference`, and `TerminalThemeId` `fromValue` for all valid values and invalid/unknown values (`FormatException`).
- Unit-test `AppPreferences` `fromJson`/`toJson` round-trips, missing-key defaults, invalid-type handling, `copyWith`, and `==`/`hashCode`.
- Unit-test `SharedPreferencesAppPreferencesRepository` using `SharedPreferences.setMockInitialValues(...)` (empty defaults, save/reload round-trip, corrupted/unknown enum handling).
- Unit-test `AppPreferencesController` using `ProviderContainer.test` and `InMemoryAppPreferencesRepository`.
- Verify `lib/core/preferences/` contains zero `flutter`, `material_ui`, `shared_preferences`, or `riverpod` imports.
