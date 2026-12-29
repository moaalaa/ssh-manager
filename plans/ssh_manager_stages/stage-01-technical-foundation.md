# Stage 1 — Technical Foundation & App Shell

- **Status:** Completed (Pending User Acceptance)
- **User Accepted:** No

## 1. Objective

Turn the Flutter starter scaffold (`lib/main.dart` "Hello World") into a complete, tested application foundation before any database, security, SSH, or terminal features begin: wire Riverpod 3 (no codegen), `go_router` 18 (3-tab bottom `NavigationBar`: `Servers`, `Sessions`, `Settings` with a 1-tap theme toggle in the top bar), Arabic/English `gen-l10n` with RTL/LTR enforcement and an invariant `LtrBoundary`, Android `minSdk = 29` (Android 10), final package ID `com.mix_code.ssh_manager`, **Concept B ("Pure Prompt")** Adaptive Icon, easily swappable token-driven App/Terminal design tokens (`AppTheme.fromTokens`, `context.colors`, zero hard-coded colors; Neutral Zinc/Slate + Blue accent + 5 independent terminal themes) over decoupled `material_ui` with hybrid tactile mobile motion (`0ms` press-scale ~`0.97`, springs at `150–250ms`, Reduce Motion), 4 minimal shell-justified primitives, persistent non-secret UI preferences via `shared_preferences`, and a fake-first testing harness.

## 2. Prerequisites & Entry Gate

All entry prerequisites are now satisfied:

1. **Stage 0 accepted:** `Status: Accepted` and `User Accepted: Yes` are recorded in **both** [`plans/ssh_manager_stages/README.md`](README.md) and [`stage-00-codebase-audit.md`](stage-00-codebase-audit.md).
2. **Architecture decisions approved:** `ADR-0001`–`ADR-0012`, `SSHM-01`–`SSHM-17`, final `applicationId` `com.mix_code.ssh_manager`, Concept B ("Pure Prompt") logo, 3-tab shell layout with quick theme toggle, and `v0.1.0` doc version are all approved.

*(Stage 1 remains `Pending` until the Product Owner explicitly starts implementation.)*

## 3. Technical Decisions & ADR References

All 7 Stage 1 ADRs are **Approved**:

| ADR | Topic | Status | Stage 1 Package / Config Impact |
|---|---|---|---|
| [ADR-0001](../../docs/architecture/adr/0001-state-management-riverpod.md) | State Management — Riverpod (no codegen) | **Approved** | Add `flutter_riverpod: ^3.5.0` |
| [ADR-0002](../../docs/architecture/adr/0002-navigation-go-router.md) | Navigation — `go_router` (3-tab shell) & Terminal Tab Boundary | **Approved** | Add `go_router: ^18.2.1` |
| [ADR-0003](../../docs/architecture/adr/0003-localization-and-directionality.md) | Localization — `gen-l10n`, ARB & `LtrBoundary` | **Approved** | Add `flutter_localizations: { sdk: flutter }`, `intl: any`, `flutter: generate: true`, root `l10n.yaml` |
| [ADR-0004](../../docs/architecture/adr/0004-minimum-android-sdk.md) | Minimum Android SDK — API 29 (Android 10) & Package ID | **Approved** | Set `minSdk = 29`, `namespace` & `applicationId = "com.mix_code.ssh_manager"`, move `MainActivity.kt` package/path |
| [ADR-0005](../../docs/architecture/adr/0005-ui-architecture-and-design-system.md) | UI Architecture — Retain `material_ui`, Zinc/Slate + Blue Tokens & Hybrid Motion | **Approved** | Retain `material_ui: ^1.1.0` (resolved `1.14.0`); zero third-party UI kits |
| [ADR-0006](../../docs/architecture/adr/0006-code-organization-and-boundaries.md) | Code Organization — Feature-First & Layer Boundaries | **Approved** | No empty folders; pure-Dart `core/preferences/`; adapter in `app/preferences/` |
| [ADR-0007](../../docs/architecture/adr/0007-preferences-boundary-and-testing-foundation.md) | Stage 1 Preferences Persistence & Testing Foundation | **Approved** | Add `shared_preferences: ^2.5.6`; test fake in `test/helpers/`; docs use `v0.1.0` |

*(Stage 2–8 decisions `ADR-0008`–`ADR-0012` are also Approved, but none of their packages, schemas, or permissions belong in Stage 1.)*

**Verified environment baseline:** Flutter `3.50.3` (stable), Dart `3.14.3`, `pubspec.yaml` version `0.1.0+1`, AGP `9.3.1`, Kotlin `2.4.20`, Gradle `9.5.0`, JVM `17`, `compileSdk`/`targetSdk` `36`.

## 4. Scope & Deliverables

- **S1.1 — Project configuration & dependencies:**
  - Add `flutter_riverpod: ^3.5.0`, `go_router: ^18.2.1`, `shared_preferences: ^2.5.6`, `flutter_localizations: { sdk: flutter }`, and `intl: any` to `pubspec.yaml`.
  - Enable `flutter: generate: true` in `pubspec.yaml` and create root `l10n.yaml` (no `synthetic-package`).
  - Update `minSdk = flutter.minSdkVersion` → `minSdk = 29` and set `namespace` & `applicationId = "com.mix_code.ssh_manager"` in `android/app/build.gradle.kts` (continue inheriting `compileSdk`, `targetSdk`, `ndkVersion`).
  - Move `android/app/src/main/kotlin/com/example/ssh_manager/MainActivity.kt` → `android/app/src/main/kotlin/com/mix_code/ssh_manager/MainActivity.kt` with `package com.mix_code.ssh_manager` (still extending `FlutterActivity`), and remove the empty `com/example/ssh_manager/` folder.
  - Install **Concept B ("Pure Prompt")** branding (`ADR-0005`): master SVG (`assets/branding/app_logo.svg`), Android Adaptive Icon vector drawables (`ic_launcher_background.xml`, `ic_launcher_foreground.xml` without inner squircle centered in the 66% safe zone, `ic_launcher_monochrome.xml`), `mipmap-anydpi-v26/ic_launcher.xml` & `ic_launcher_round.xml`, and updated fallback mipmap PNGs.
- **S1.2 — Localization & directionality foundation (`ADR-0003`):**
  - Create `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` covering all Stage 1 shell strings, navigation labels, Settings controls, error fallback strings, and at least one CLDR pluralized key (to validate 6-form Arabic pluralization).
  - Run `flutter gen-l10n` so `lib/l10n/app_localizations*.dart` exists in the source tree.
  - Add `resolveLocale(AppLocale, Locale)` pure-Dart resolver and wire `GlobalMaterialLocalizations.delegates` imported from `package:material_ui/material_ui.dart`.
- **S1.3 — Persistent non-secret UI preferences (`ADR-0007`):**
  - Pure-Dart `lib/core/preferences/` (zero Flutter, plugin, or Riverpod imports):
    - Enhanced enums persisted by explicit stable string `value` (`fromValue` throws `FormatException` on unknown values): `AppLocale` (`system`, `en`, `ar`), `AppThemePreference` (`system`, `light`, `dark`), `TerminalThemeId` (`dark`, `light`, `dracula`, `nord`, `one_dark`).
    - Immutable `AppPreferences` (`const`, `final`, `copyWith`, `fromJson`/`toJson`, `==`/`hashCode`, `schemaVersion: 1`).
    - `AppPreferencesRepository` interface.
  - Concrete adapter `lib/app/preferences/shared_preferences_app_preferences_repository.dart` backed by `shared_preferences: ^2.5.6` (non-secret UI preferences ONLY — zero credentials, zero relational records).
  - Riverpod wiring (`appPreferencesRepositoryProvider`, `appPreferencesControllerProvider` as `AsyncNotifier`) under `lib/app/bootstrap/`.
- **S1.4 — Semantic design tokens & themes (`ADR-0005`):**
  - `ThemeExtension` tokens under `lib/shared/design_system/tokens/`: `AppColorTokens` (Neutral Zinc/Slate surfaces + Blue accent, Light & Dark), `AppSpacingTokens`, `AppRadiusTokens`, `AppSizingTokens`, `AppMotionTokens` (hybrid tactile physics: `0ms` touch-down press-scale `~0.97`, interruptible spring curves, `150–250ms` durations, Reduce Motion helper returning `Duration.zero`), `TerminalThemeTokens` (all 5 built-in terminal themes: `Dark`, `Light`, `Dracula`, `Nord`, `One Dark`, each with surface/cursor/selection + 16 ANSI colors, independent of app theme), and `design_system_context.dart` (`context.colors`, `context.spacing`, `context.radii`, `context.sizing`, `context.motion`).
  - `AppTheme.fromTokens(AppColorTokens colors, ...)` factory in `lib/app/theme/app_theme.dart` mapping tokens onto `material_ui`'s `ThemeData` so swapping palettes or adding future app theme presets touches only `app_color_tokens.dart` — zero hard-coded `Color(0x...)` or `Colors.*` values in screens, shell views, or components.
- **S1.5 — Minimal reusable components (`ADR-0005`):**
  - Build ONLY the 4 primitives justified by Stage 1 screens (see §8): `AppButton` (with tactile `0ms` press-scale ~`0.97` + spring settle at mobile speed, honoring Reduce Motion), `AppSurfaceCard`, `AppEmptyState`, `LtrBoundary`.
- **S1.6 — Bootstrap, `go_router`, and App Shell (`ADR-0001`, `ADR-0002`):**
  - Replace Hello World in `lib/main.dart` with `ProviderScope` bootstrapping `SshManagerApp` (`lib/app/app.dart`).
  - Implement `lib/app/navigation/app_routes.dart`, `app_router.dart` (`Provider<GoRouter>` with `StatefulShellRoute.indexedStack` 3-tab shell: `Servers`, `Sessions`, `Settings`), and `lib/app/shell/` views (including a quick 1-tap Light/Dark toggle action in `AppShellScaffold`'s top bar, see §7).
  - Reserve clean route constants and redirect-hook notes for future `/lock` (Stage 2), `/onboarding` (Stage 8), `/servers/:serverId/projects` (Stage 4), and `/servers/:serverId/projects/:projectId/terminal` (Stage 5+).
- **S1.7 — Testing foundation (`ADR-0007`):**
  - Create `test/helpers/in_memory_app_preferences_repository.dart`, `test/helpers/test_app.dart`, and full Stage 1 unit/widget test suite (see §11).
- **S1.8 — Feature documentation:**
  - Create `docs/app_foundation.md` per `.ai/guidelines/feature_docs.md` template using **`Version added: v0.1.0`** (`pubspec.yaml` `0.1.0+1`).

## 5. Explicit Exclusions (Out of Scope)

- **No relational DB / Drift / SQLite / `build_runner`** (`ADR-0008` belongs strictly to Stage 2+).
- **No security / App Lock implementation** (no `flutter_secure_storage`, no `local_auth`, no `cryptography`, no PIN flow, no `FLAG_SECURE`, no `android:allowBackup="false"` yet, no `MainActivity` migration to `FlutterFragmentActivity` — `ADR-0009` belongs strictly to Stages 2 & 8).
- **No Android manifest permissions or deep links** (no `INTERNET`, `USE_BIOMETRIC`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_SPECIAL_USE`, `POST_NOTIFICATIONS`, no `assetlinks`).
- **No product feature CRUD** (no Server, Group, Tag, SSH Key, Project, Template, Shortcut, or Notes models/repositories/screens).
- **No SSH engine, PTY, terminal emulator, terminal tabs, session registry, background FGS, or notifications** (`dartssh2`, `xterm3`, `flutter_foreground_task`, `flutter_local_notifications` belong strictly to Stages 3–6).
- **No speculative component catalog** (no custom inputs, password fields, search bars, badges, dialogs, bottom sheets, segmented controls, or terminal toolbar widgets yet).
- **Zero Phase B / SFTP references** (no SFTP enums, models, routes, placeholders, or imports).

## 6. Architecture & Responsibility Boundaries

| Location | Owns | May Depend On | Must NOT |
|---|---|---|---|
| `lib/main.dart` | Entry point, `ProviderScope` bootstrap | `lib/app/app.dart`, `flutter_riverpod` | Contain routing, theme, or business logic |
| `lib/l10n/` | ARB bundles & generated `AppLocalizations` | `flutter`, `intl` | Hold business logic or hard-coded colors |
| `lib/core/preferences/` | Pure-Dart preferences enums, `AppPreferences`, `resolveLocale`, `AppPreferencesRepository` interface | Dart SDK only | Import `flutter`, `material_ui`, `shared_preferences`, or `riverpod` |
| `lib/app/preferences/` | `SharedPreferencesAppPreferencesRepository` adapter (non-secret UI prefs only) | `lib/core/preferences/`, `shared_preferences` | Store secrets or relational entities; import `riverpod` or widgets |
| `lib/shared/design_system/` | Semantic `ThemeExtension` tokens + 4 minimal UI primitives | `material_ui` (and `TerminalThemeId` from `core/preferences/`) | Import `riverpod`, storage, SSH, or app routes |
| `lib/app/` | `SshManagerApp`, `Provider<GoRouter>`, Riverpod bootstrap providers, `AppTheme`, locale wiring, shell scaffold & Stage 1 shell views | `core/`, `shared/`, `l10n/`, `app/preferences/`, `flutter_riverpod`, `go_router`, `material_ui` | Implement SSH sockets, SQLite, or secret storage |

**Critical cross-cutting boundaries:**
- **Riverpod vs domain:** Domain/data classes never import `riverpod` or `flutter_riverpod`; Riverpod coordinates state and constructor injection only.
- **`go_router` vs Terminal tabs:** Terminal tabs and SSH session lifecycles are **never** `go_router` routes. Dialogs, bottom sheets, menus, and snackbars stay on native Navigator/Overlay.
- **`shared_preferences` vs Drift/Secure Storage:** `shared_preferences` holds ONLY lightweight non-secret UI prefs (`app_locale`, `app_theme`, `terminal_theme`, `prefs_schema_version`). Structured records go to Stage 2 Drift (`ADR-0008`); secrets go to Stage 2 Keystore (`ADR-0009`).
- **`.ai/guidelines/ui-design.md` reconciliation (`ADR-0005`):** Retain `48dp` tap targets, asymmetric button padding (`12`/`24`, `16` icon side, border subtracted), `24dp` spacing + surface shift over heavy lines, `6–8%` dividers, visible `≥ 3:1` input borders, tactile `0ms` touch-down press-scale (~`0.97`), interruptible springs, continuous corners, and truthful SSH feedback (§4.2). Cap motion at snappy mobile speeds (`150–250ms`) honoring Reduce Motion; drop web CSS/JS specifics, desktop hover effects, and fake progress bars.

## 7. Screens & Application Shell Elements Needed in Stage 1

| Route / View | Widget | Purpose in Stage 1 | Replaced / Extended By |
|---|---|---|---|
| Persistent Shell | `AppShellScaffold` | Wraps `StatefulNavigationShell` with confirmed 3-tab `NavigationBar` (`Servers`, `Sessions`, `Settings`), top `AppBar` with quick 1-tap Light/Dark theme toggle action (switch anytime without leaving the current screen), safe areas, RTL-safe labels/icons | Stage 3–8 *(may add global search trigger in Stage 8)* |
| `/servers` *(initial)* | `ServersShellView` | Uses `AppSurfaceCard` + `AppEmptyState` explaining primary flow (`Servers → Projects → Terminal`); **no fake server list or CRUD** | Stage 3 *(real Servers list)* |
| `/sessions` | `SessionsShellView` | Uses `AppEmptyState` explaining active SSH sessions will appear here; no fake active sessions | Stage 6 *(real Active Sessions registry)* |
| `/settings` | `SettingsShellView` | Working controls persisted across cold restarts via `shared_preferences`: **App Language** (`System`, `English`, `العربية`), **App Theme** (`System`, `Light`, `Dark`), and **Terminal Theme** selector (`Dark`, `Light`, `Dracula`, `Nord`, `One Dark`) with `LtrBoundary` + `AppSurfaceCard` preview swatch | Stage 8 *(full Settings, App Lock timeout, haptics, diagnostics, onboarding replay)* |
| Fallback (`errorBuilder`) | `RouteErrorScreen` | Localized error message + `AppButton` returning safely to `/servers` | Retained & expanded as needed |

*(Reserved route constants — NOT rendered as screens in Stage 1: `/lock` for Stage 2, `/onboarding` for Stage 8, `/servers/:serverId/projects` for Stage 4, `/servers/:serverId/projects/:projectId/terminal` for Stage 5+.)*

## 8. Reusable Components Needed for Stage 1

Only **4** components justified by Stage 1's shell views and `ADR-0003`/`ADR-0005`:

| Component | File | Purpose & Minimal API | Visual / Interaction / A11y Contract | Consumed By |
|---|---|---|---|---|
| `AppButton` | `lib/shared/design_system/components/app_button.dart` | Variants: `primary`, `secondary`, `outlined`, `ghost`, `destructive`; `label`, `onPressed`, optional `leadingIcon`, `isLoading` | Width intrinsic (`auto`), min height `48dp`, padding `12dp` vertical / `24dp` horizontal (`16dp` on icon side; border width subtracted for `outlined` so total height stays `48dp`). Uses `EdgeInsetsDirectional` for RTL. `0ms` touch-down press-scale (`~0.97`) with interruptible spring settle (`150–250ms`), disabled when Reduce Motion is on. Disabled & loading states announce properly to TalkBack; never fakes progress. | `RouteErrorScreen`, `AppEmptyState` *(optional action)* |
| `AppSurfaceCard` | `lib/shared/design_system/components/app_surface_card.dart` | Flat elevated surface container (`child`, optional `padding`, optional `onTap`, optional `selected`) | Separates via subtle surface shift (`surface` / `elevatedSurface`) over heavy outlines; border only on `selected` / focus state. Continuous/rounded `AppRadiusTokens.card` (`12dp`) and `EdgeInsetsDirectional`. | `SettingsShellView`, `ServersShellView` |
| `AppEmptyState` | `lib/shared/design_system/components/app_empty_state.dart` | Centered empty-state layout (`icon`, `title`, `description`, optional `action` widget) | Uses `AppSpacingTokens` (`24dp` section gap rhythm), supports Dynamic Text Scaling without overflow (scrollable fallback), RTL-aligned copy, semantic headings. | `ServersShellView`, `SessionsShellView` |
| `LtrBoundary` | `lib/shared/design_system/components/ltr_boundary.dart` | Wraps `Directionality(textDirection: TextDirection.ltr, child: ...)` | Guarantees subtree stays LTR even under Arabic (`ar`) RTL locale. Zero visual chrome. | `SettingsShellView` *(terminal theme preview)*, Stage 5+ Terminal workspace & inline technical strings |

**Explicitly deferred component families (build in owning stages):** Text/password/search inputs, badges/status chips, dialogs & destructive confirmations, bottom sheets, menus, segmented controls, server/project summary cards, toasts/snackbars, terminal tab bar/output/input/toolbar.

## 9. Expected File & Folder Structure

Zero empty directories — every file listed below has a real Stage 1 responsibility:

```text
l10n.yaml                                              # gen-l10n config (no synthetic-package)
pubspec.yaml                                           # + flutter_riverpod, go_router, shared_preferences, flutter_localizations, intl, generate: true
assets/branding/
  app_logo.svg                                         # Master vector: Concept B ("Pure Prompt") >_
android/app/build.gradle.kts                           # minSdk = 29, namespace & applicationId = "com.mix_code.ssh_manager"
android/app/src/main/kotlin/com/mix_code/ssh_manager/
  MainActivity.kt                                      # Relocated package (still extends FlutterActivity until Stage 2)
android/app/src/main/res/
  drawable/ic_launcher_background.xml                  # Matte Zinc-950 (#09090B)
  drawable/ic_launcher_foreground.xml                  # White > & electric-blue _ (66% safe zone, no inner squircle)
  drawable/ic_launcher_monochrome.xml                  # 1-color themed/notification-ready >_ mark
  mipmap-anydpi-v26/ic_launcher.xml                    # Adaptive icon descriptor
  mipmap-anydpi-v26/ic_launcher_round.xml              # Round adaptive icon descriptor
  mipmap-*/ic_launcher.png                             # Regenerated fallback launcher PNGs

lib/
  main.dart                                            # ProviderScope bootstrap (loads prefs before/with app)
  l10n/
    app_en.arb                                         # English template ARB
    app_ar.arb                                         # Arabic ARB (incl. CLDR plurals)
    app_localizations.dart                             # Generated (committed)
    app_localizations_en.dart                          # Generated (committed)
    app_localizations_ar.dart                          # Generated (committed)
  core/
    preferences/
      app_locale.dart                                  # AppLocale enum + resolveLocale()
      app_theme_preference.dart                        # AppThemePreference enum
      terminal_theme_id.dart                           # TerminalThemeId enum
      app_preferences.dart                             # Immutable model (copyWith, fromJson/toJson, ==/hashCode, schemaVersion)
      app_preferences_repository.dart                  # Pure-Dart interface only
  shared/
    design_system/
      tokens/
        app_color_tokens.dart                          # ThemeExtension<AppColorTokens> (Neutral Zinc/Slate + Blue, Light/Dark)
        app_spacing_tokens.dart                        # ThemeExtension<AppSpacingTokens>
        app_radius_tokens.dart                         # ThemeExtension<AppRadiusTokens>
        app_sizing_tokens.dart                         # ThemeExtension<AppSizingTokens>
        app_motion_tokens.dart                         # ThemeExtension<AppMotionTokens> (hybrid spring + Reduce Motion helper)
        terminal_theme_tokens.dart                     # ThemeExtension<TerminalThemeTokens> (5 built-in themes)
        design_system_context.dart                     # BuildContext getters (context.colors, spacing, radii, sizing, motion)
      components/
        app_button.dart
        app_surface_card.dart
        app_empty_state.dart
        ltr_boundary.dart
  app/
    app.dart                                           # SshManagerApp (MaterialApp.router)
    preferences/
      shared_preferences_app_preferences_repository.dart # shared_preferences adapter (non-secret UI prefs only)
    bootstrap/
      app_preferences_providers.dart                   # Repository + AsyncNotifier controller providers
    navigation/
      app_routes.dart                                  # Route path constants & reserved Stage 2/4/5/8 paths
      app_router.dart                                  # Provider<GoRouter> (StatefulShellRoute.indexedStack)
    theme/
      app_theme.dart                                   # ThemeData builders (Light/Dark) + TerminalThemeTokens lookup
    shell/
      app_shell_scaffold.dart                          # Confirmed 3-tab bottom NavigationBar shell
      servers_shell_view.dart
      sessions_shell_view.dart
      settings_shell_view.dart
      route_error_screen.dart

test/
  helpers/
    in_memory_app_preferences_repository.dart          # Deterministic fake repo (test-only)
    test_app.dart                                      # Pump helper with ProviderScope overrides & fake repos
  core/
    preferences/
      app_preferences_test.dart                        # Enums, fromJson/toJson, copyWith, ==/hashCode, resolver
  app/
    preferences/
      shared_preferences_app_preferences_repository_test.dart # SharedPreferences.setMockInitialValues tests
    bootstrap/
      app_preferences_controller_test.dart             # ProviderContainer.test state transitions
    navigation/
      app_router_test.dart                             # Initial route, 3-tab branch preservation, errorBuilder fallback
    app_shell_test.dart                                # Bootstrap, theme switching, Arabic RTL vs LtrBoundary, text scaling
  shared/
    design_system/
      tokens_test.dart                                 # Token lerp/copyWith, 5 terminal themes, Reduce Motion, contrast
      app_button_test.dart                             # 48dp height, asymmetric & icon padding, bordered parity, press-scale, RTL
      app_empty_state_test.dart                        # Dynamic text scaling, optional action, RTL

docs/
  app_foundation.md                                    # Mandatory feature doc (Version added: v0.1.0)
```

*(Note: `lib/features/` is intentionally NOT created in Stage 1 because no product feature exists yet — Stage 2 creates `lib/features/app_lock/` when real code lands.)*

## 10. Implementation Order & Task Dependencies

| Order | Task | Depends On | Key Output |
|---|---|---|---|
| **T1** | Configure `pubspec.yaml`, `l10n.yaml`, and `android/app/build.gradle.kts` (`minSdk = 29`, `namespace`/`applicationId = "com.mix_code.ssh_manager"`), relocate `MainActivity.kt` to `com/mix_code/ssh_manager/`, and add Concept B ("Pure Prompt") master SVG + Android Adaptive/monochrome icon assets. Run `flutter pub get`. | Stage 0 Accepted (§2) | Resolved deps, Gradle floor, final ID & branding assets |
| **T2** | Author `app_en.arb` and `app_ar.arb`, then run `flutter gen-l10n`. | T1 | Generated `lib/l10n/app_localizations*.dart` |
| **T3** | Implement pure-Dart `lib/core/preferences/` and `lib/app/preferences/shared_preferences_app_preferences_repository.dart`. | T1 | Pure-Dart prefs contract + persistent adapter |
| **T4** | Implement semantic tokens + `design_system_context.dart` under `lib/shared/design_system/tokens/` and `AppTheme.fromTokens(...)` in `lib/app/theme/app_theme.dart`. | T3 *(for `TerminalThemeId`)* | Token-driven Light/Dark `ThemeData` + 5 terminal themes |
| **T5** | Implement the 4 minimal primitives (`AppButton`, `AppSurfaceCard`, `AppEmptyState`, `LtrBoundary`). | T4 | Minimal reusable UI kit |
| **T6** | Implement Riverpod bootstrap providers, `AppRoutes`, `goRouterProvider`, `AppShellScaffold`, shell views, `RouteErrorScreen`, `SshManagerApp`, and replace `lib/main.dart`. | T2, T3, T4, T5 | Working 3-tab App Shell |
| **T7** | Add `test/helpers/` and all Stage 1 unit/widget tests listed in §9 / §11. Run all verification checks (§12). | T6 | Passing tests, format, analyze, debug APK build |
| **T8** | Create `docs/app_foundation.md` (`v0.1.0`), update Stage 1 status to `Completed (Pending User Acceptance)` in both `README.md` and this file, and **stop** for user review. | T7 | Complete, documented Stage 1 |

## 11. Testing Strategy

Follow `.ai/guidelines/feature_docs.md` and `.ai/guidelines/database_conventions.md`:

- **Unit tests (no widget pumping):**
  - `test/core/preferences/app_preferences_test.dart`: valid & invalid/unknown values for `AppLocale`, `AppThemePreference`, and `TerminalThemeId` (`FormatException`); `AppPreferences` `fromJson`/`toJson` round-trips, missing-key defaults, invalid-type rejection, `copyWith`, `==`/`hashCode`; `resolveLocale` behavior (explicit `ar`/`en` overriding OS locale, `system` mapping `ar*` → `ar` else `en`).
  - `test/app/preferences/shared_preferences_app_preferences_repository_test.dart`: `SharedPreferences.setMockInitialValues(...)` covering empty defaults, save/reload round-trip across repository instances (simulating cold restart), and safe fallback/error handling for corrupted/unknown stored enum values.
  - `test/app/bootstrap/app_preferences_controller_test.dart`: `ProviderContainer.test` with `InMemoryAppPreferencesRepository` verifying load, `setLocale`, `setThemePreference`, `setTerminalTheme`, and `==` rebuild discipline.
  - `test/shared/design_system/tokens_test.dart`: `copyWith` & `lerp`, all 5 `TerminalThemeId` palettes (16 ANSI colors each), `AppMotionTokens` Reduce Motion helper returning `Duration.zero`, and WCAG contrast checks (`foreground`/`background`, `primary`/`onPrimary`, `inputBorder`/`background` ≥ 3:1).
- **Widget tests (`testWidgets` via `test/helpers/test_app.dart`):**
  - `test/shared/design_system/app_button_test.dart`: `48dp` minimum height, asymmetric padding (`12`/`24`), icon-side padding (`16`), outlined button border-subtracted height parity (`48dp`), `0ms` touch-down press-scale response (disabled when Reduce Motion is enabled), disabled/loading TalkBack semantics, RTL icon alignment.
  - `test/shared/design_system/app_empty_state_test.dart`: rendering under large dynamic text scale without overflow, optional action, RTL layout.
  - `test/app/navigation/app_router_test.dart`: initial route `/servers`, switching across all 3 shell tabs preserves indexed-stack state, unknown route displays localized `RouteErrorScreen` and recovers to `/servers`, native modal dialog opens/closes without altering `go_router` route.
  - `test/app/app_shell_test.dart`: clean bootstrap, theme switching from both `/settings` and the quick 1-tap `AppShellScaffold` top-bar toggle (instant swap + persists via repository), language switching (`en` LTR ↔ `ar` RTL) independently of device locale, `LtrBoundary` stays strictly `TextDirection.ltr` under Arabic locale, Arabic CLDR plural formatting, terminal theme selector switching independently of app theme, high text scale (`1.5x`–`2.0x`), and `disableAnimations: true`.

## 12. Verification Commands

Run all commands in order and report actual outputs:

```powershell
flutter pub get
flutter gen-l10n
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test test/core/preferences/app_preferences_test.dart
flutter test
flutter build apk --debug
```

*(If `flutter build apk --debug` fails due to local environment tooling, report the exact error truthfully and resolve or escalate — never fabricate a pass.)*

## 13. Acceptance Criteria & Definition of Done

- [x] Stage 0 accepted (`User Accepted: Yes`) recorded in both `README.md` and `stage-00-codebase-audit.md` before implementation started.
- [x] `flutter_riverpod: ^3.5.0`, `go_router: ^18.2.1`, `shared_preferences: ^2.5.6`, `flutter_localizations`, and `intl` installed; zero `build_runner`/codegen packages; zero Drift/crypto/SSH/terminal/UI-kit packages.
- [x] `minSdk = 29`, `namespace = "com.mix_code.ssh_manager"`, and `applicationId = "com.mix_code.ssh_manager"` set in `android/app/build.gradle.kts`; `MainActivity.kt` moved to `com/mix_code/ssh_manager/` (still extending `FlutterActivity`); old `com/example/ssh_manager/` removed; `AndroidManifest.xml` untouched.
- [x] `lib/core/preferences/` has zero `flutter`, `material_ui`, `shared_preferences`, or `riverpod` imports; all enums persist explicit string `value` (never `.index`).
- [x] `SharedPreferencesAppPreferencesRepository` stores ONLY non-secret UI prefs and persists language, app theme, and terminal theme across simulated cold restarts.
- [x] Zero legacy Riverpod 2 APIs (`StateProvider`, `StateNotifier`, `StateNotifierProvider`).
- [x] Single stable `Provider<GoRouter>` with 3-tab bottom `NavigationBar`; terminal tabs are NOT routes.
- [x] Arabic RTL / English LTR work independently of device locale; `LtrBoundary` remains LTR under Arabic locale; all Stage 1 user-facing strings come from ARB files.
- [x] Light/Dark Neutral Zinc/Slate + Blue app themes (via `AppTheme.fromTokens` + `context.*` accessors, zero hard-coded `Color(0x...)`/`Colors.*` in shell/components) and all 5 independent terminal theme tokens exist and pass contrast/unit tests; quick 1-tap AppBar theme toggle works from any shell screen and persists immediately; only the 4 justified Stage 1 UI primitives are implemented with hybrid tactile motion honoring Reduce Motion.
- [x] Concept B ("Pure Prompt") master SVG, Android Adaptive Icon XMLs (`background`/`foreground`/`monochrome` + `mipmap-anydpi-v26`), and updated fallback mipmap PNGs are in place.
- [x] Zero empty folders under `lib/` or `test/`, and zero Phase B / SFTP references.
- [x] Verification commands pass with zero issues/regressions (`flutter gen-l10n`, `dart format`, `flutter analyze --no-pub`, targeted + full `flutter test` `39/39`; Android APK verified via `flutter build apk --debug --target-platform android-arm64 --android-project-arg=kotlin.incremental=false` after Windows file-lock errors on multi-ABI defaults — see `docs/app_foundation.md` Notes).
- [x] `docs/app_foundation.md` created (`Version added: v0.1.0`) matching actual code and tests.
- [x] `plans/ssh_manager_stages/README.md` and this file updated to `Status: Completed (Pending User Acceptance)` and `User Accepted: No`, then **STOP** for Product Owner acceptance.

## 14. Risks & Technical Constraints

| Risk | Mitigation |
|---|---|
| `ambiguous_import` between `material_ui` and `flutter_localizations` | Import `GlobalMaterialLocalizations.delegates` from `package:material_ui/material_ui.dart`; only use `show GlobalWidgetsLocalizations` if ever imported directly. |
| `flutter gen-l10n` fails if `synthetic-package` is set | Omit `synthetic-package` in `l10n.yaml` and import from `lib/l10n/app_localizations.dart`. |
| Riverpod 3 skips rebuilds or uses legacy APIs | Implement `==` and `hashCode` on `AppPreferences` and state objects; ban `package:flutter_riverpod/legacy.dart`; check `ref.mounted` after `await` gaps. |
| `GoRouter` recreated on state changes loses navigation history | Keep `goRouterProvider` free of `ref.watch` on volatile state; use `refreshListenable` when Stage 2 adds App Lock redirects. |
| Scope creep into `shared_preferences` | Restrict `SharedPreferencesAppPreferencesRepository` strictly to non-secret UI prefs (`app_locale`, `app_theme`, `terminal_theme`, `prefs_schema_version`). Relational data belongs in Stage 2 Drift (`ADR-0008`); secrets belong in Stage 2 secure storage (`ADR-0009`). |
| Unverified contrast in Zinc/Slate + Blue palette | Validate paired contrast ratios in `tokens_test.dart` and adjust any pair below WCAG AA (`4.5:1` text, `3:1` input border/large text). |
| Press-scale spring jank or ignored Reduce Motion | Keep press-scale simple (`AnimatedScale` / `SpringSimulation` on `transform` only) and short-circuit to `Duration.zero` / no scale when `MediaQuery.disableAnimationsOf(context)` is `true`. |

## 15. Required Documentation Updates

- **Upon Stage 1 implementation completion:**
  - Create `docs/app_foundation.md` following `.ai/guidelines/feature_docs.md` (`Version added: v0.1.0`).
  - Record actual verification command outputs and set Stage 1 to `Completed (Pending User Acceptance)` / `User Accepted: No` in both this file and [`README.md`](README.md).
  - If any ADR decision shifts during implementation, update the ADR with a clear note and request Product Owner confirmation before proceeding.
