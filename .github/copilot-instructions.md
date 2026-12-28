# GitHub Copilot Instructions — SSH Manager

## Project Overview

`ssh_manager` is a Flutter/Dart application (Dart SDK `^3.14.3`, Material UI).

## Common Commands

- **Install dependencies:** `flutter pub get`
- **Run all tests:** `flutter test`
- **Run a targeted test:** `flutter test test/<path>_test.dart`
- **Static analysis:** `flutter analyze`
- **Format code:** `dart format .`

## Mandatory Guidelines (Read Before Coding)

Read and follow these guidelines in `.ai/guidelines/` before making changes:

- [`.ai/guidelines/feature_docs.md`](../.ai/guidelines/feature_docs.md) — Review existing `docs/` and `lib/` code first; create or update `docs/<feature_name>.md` (`snake_case`, version from `pubspec.yaml` or `CHANGELOG.md`) in the same change; ship unit/widget tests (`flutter test`, using fakes/mocks instead of live SSH servers) and pass `flutter analyze`.
- [`.ai/guidelines/database_conventions.md`](../.ai/guidelines/database_conventions.md) — Keep local schemas versioned and backwards-compatible; never store SSH passwords, private keys, passphrases, or tokens in plain storage (use platform secure storage); use Dart 3 enhanced enums persisted by explicit string `value` (never `.index`); prefer immutable models (`const`, `final`, `copyWith`, `fromJson`/`toJson`).
- [`.ai/guidelines/ui-design.md`](../.ai/guidelines/ui-design.md) — Follow button sizing/padding, spacing-over-borders layout, spring/physical motion, and truthful SSH remote-operation feedback (never fake command completion or progress).

## Project Skills (`.agents/skills/<name>/SKILL.md`)

When a task matches one of the skills below, read its `SKILL.md` before proceeding.

### Planning
- `splite-plan-to-stages` (also at `.ai/skills/splite-plan-to-stages/SKILL.md`)

### Flutter
- `flutter-apply-architecture-best-practices`
- `flutter-build-responsive-layout`
- `flutter-fix-layout-issues`
- `flutter-add-widget-test`
- `flutter-add-integration-test`
- `flutter-add-widget-preview`
- `flutter-implement-json-serialization`
- `flutter-setup-declarative-routing`
- `flutter-setup-localization`
- `flutter-use-http-package`

### Dart
- `dart-add-unit-test`
- `dart-generate-test-mocks`
- `dart-collect-coverage`
- `dart-migrate-to-checks-package`
- `dart-run-static-analysis`
- `dart-fix-runtime-errors`
- `dart-resolve-package-conflicts`
- `dart-use-pattern-matching`
- `dart-use-primary-constructors`
- `dart-use-path-package`
- `dart-write-documentation`
- `dart-use-doc-examples`
- `dart-build-cli-app`
- `dart-use-ffigen`
- `dart-setup-ffi-assets`
