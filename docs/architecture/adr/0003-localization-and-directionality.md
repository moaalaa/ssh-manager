# ADR-0003: Localization & Directionality — Flutter `gen-l10n` + ARB & LTR Boundary

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** Stage 1 (applies to all subsequent Phase A stages)
- **Related Decisions / Docs:** [Product Requirements §9.2](../../idea/README.md), [Design System §3–4](../../design/design-system.md), [ADR-0005](0005-ui-architecture-and-design-system.md), [ADR-0007](0007-preferences-boundary-and-testing-foundation.md)
- **Stage 0 Gap Note:** Stage 0 did not assign an `SSHM-*` open-decision ID specifically for localization strategy; this ADR closes that gap.

## Context

Product requirements (`docs/idea/README.md` §9.2) mandate from the initial release:
- **Arabic (`ar`) and English (`en`)** support from the beginning.
- **RTL layout** when Arabic is active; **LTR layout** when English is active.
- **Application language independent of system/device language** (user can choose explicitly).
- **Persistent user language preference** (persisted across cold restarts immediately in Stage 1 via `shared_preferences` behind `AppPreferencesRepository` per [ADR-0007](0007-preferences-boundary-and-testing-foundation.md)).
- **Terminal remains LTR** regardless of application locale.

Verified baseline facts:
- Flutter `3.50.3` / Dart `3.14.3`.
- `pubspec.lock` already resolves `flutter_localizations` (SDK) and `intl: 0.20.3` transitively through `material_ui: 1.14.0`, though neither is declared as a direct dependency in `pubspec.yaml` yet.
- Flutter removed the legacy synthetic `package:flutter_gen` output mode; generated localization files must be emitted directly into the source tree (e.g., `lib/l10n/`).
- `material_ui` exports its own `GlobalMaterialLocalizations.delegates` bundling Material, Cupertino, and Widgets delegates; bare-importing `package:flutter_localizations/flutter_localizations.dart` alongside `package:material_ui/material_ui.dart` triggers `ambiguous_import`.

## Decision

1. **Adopt Flutter's official `gen-l10n` + ARB pipeline.**
   - Declare `flutter_localizations: { sdk: flutter }` and `intl: any` as direct dependencies in `pubspec.yaml`.
   - Enable `flutter: generate: true` in `pubspec.yaml`.
   - Add root `l10n.yaml` configured with:
     - `arb-dir: lib/l10n`
     - `template-arb-file: app_en.arb`
     - `output-localization-file: app_localizations.dart`
     - `use-escaping: true`
     - Do **NOT** set `synthetic-package` (removed in modern Flutter).
   - Commit `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, and generated `lib/l10n/app_localizations*.dart` in the source tree, imported directly from `lib/l10n/app_localizations.dart`.
2. **Wire localization delegates through `material_ui`:**
   - Pass `[AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates]` using `package:material_ui/material_ui.dart`.
   - If `GlobalWidgetsLocalizations` is ever needed directly, import it with `show GlobalWidgetsLocalizations` to prevent `ambiguous_import`.
   - Set `supportedLocales: [Locale('en'), Locale('ar')]`.
3. **Model user language choice with a Dart 3 enhanced enum (`AppLocale`):**
   - Persist by explicit stable string `value` (per `.ai/guidelines/database_conventions.md`; never `.index`):
     - `AppLocale.system('system')` — resolves to `Locale('ar')` when device locale language code is `ar`, otherwise `Locale('en')`.
     - `AppLocale.english('en')` — forces `Locale('en')` independently of device language.
     - `AppLocale.arabic('ar')` — forces `Locale('ar')` independently of device language.
   - Expose a pure-Dart resolver `resolveLocale(AppLocale preference, Locale deviceLocale)` so locale resolution is unit-testable without widget pumping.
4. **Enforce RTL-safe layout rules across all general app UI:**
   - Use directional APIs everywhere: `EdgeInsetsDirectional`, `AlignmentDirectional`, `BorderRadiusDirectional`, `PositionedDirectional`, `TextAlign.start`, and directional icons that mirror automatically in RTL.
   - Avoid physical `left`/`right` spacing unless explicitly required for an LTR technical element.
5. **Enforce an invariant LTR boundary (`LtrBoundary`):**
   - Provide a reusable `LtrBoundary` widget wrapping `Directionality(textDirection: TextDirection.ltr, child: ...)`.
   - Mandatory for the entire Terminal workspace (Stage 5+) and recommended for inline technical strings inside Arabic UI (hostnames, IPs, ports, POSIX remote paths, SSH fingerprints, commands).

## Alternatives Considered

- **`slang` / `slang_flutter`:** Strong type safety and clean JSON/YAML syntax, zero `BuildContext` lookup boilerplate. However, it adds third-party codegen (`dart run slang`) and requires custom plural resolvers for Arabic's full 6-form CLDR plural rules (`=0`, `=1`, `=2`, `few`, `many`, `other`), which `intl` / `gen-l10n` supports natively out of the box.
- **`easy_localization`:** Convenient runtime JSON loading and dynamic updates, but uses untyped string keys (`'key'.tr()`) with no compile-time safety against typos/missing keys, weaker maintenance velocity, and unnecessary runtime parsing for a local-first app with bundled translations.

## Consequences & Trade-offs

- **Positive:**
  - Zero extra third-party runtime dependencies; long-term official Flutter/Dart support.
  - Native CLDR 6-form Arabic pluralization (`zero`, `one`, `two`, `few`, `many`, `other`) via `intl`.
  - Compile-time checked translation keys and placeholder signatures.
  - Seamless RTL mirroring across `material_ui` widgets (`Scaffold`, `AppBar`, `NavigationBar`, dialogs, sheets).
- **Negative / Risks:**
  - ARB JSON metadata (`@key` descriptions/placeholders) is more verbose than plain YAML/JSON.
  - `flutter pub get` / `flutter gen-l10n` must be run after editing `.arb` files to regenerate `app_localizations*.dart`.

## Verification / Implementation Notes

- Unit-test `AppLocale.fromValue` (accepted, unknown/invalid values) and `resolveLocale` (explicit `ar`/`en` overriding device locale, `system` falling back cleanly to `en` for non-Arabic locales).
- Add at least one Arabic pluralized key in Stage 1 tests to verify 6-form CLDR plural formatting compiles and renders accurately.
- Widget-test that switching to `AppLocale.arabic` sets `Directionality.of(...) == TextDirection.rtl` in the app shell while `LtrBoundary` subtrees remain `TextDirection.ltr`.
- Keep all user-visible strings out of Dart widgets and inside ARB files from Stage 1 onward.
