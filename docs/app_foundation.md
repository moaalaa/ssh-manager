# App Foundation & Shell

- **Version added:** v0.1.0
- **Status:** active

## Summary

Establishes SSH Manager's core Flutter application foundation (Stage 1): Riverpod 3 state/DI wiring (without code generation), `go_router` 18 3-tab shell (`Servers`, `Sessions`, `Settings`), Arabic/English `gen-l10n` localization with RTL/LTR enforcement and an invariant `LtrBoundary`, persistent non-secret UI preferences via `shared_preferences`, Android `minSdk = 29` and final package ID `com.mix_code.ssh_manager`, Concept B ("Pure Prompt") Adaptive Icon branding, token-driven `AppTheme.fromTokens` design system with hybrid tactile mobile motion and a 1-tap Light/Dark top-bar toggle, and 4 minimal reusable UI primitives.

## Input

- **Persisted local preferences (`shared_preferences`, non-secret only):**
  - `prefs_schema_version` (`int`, currently `1`)
  - `app_locale` (`String` enum value: `'system'`, `'en'`, `'ar'`)
  - `app_theme` (`String` enum value: `'system'`, `'light'`, `'dark'`)
  - `terminal_theme` (`String` enum value: `'dark'`, `'light'`, `'dracula'`, `'nord'`, `'one_dark'`)
- **Device platform signals:** host locale (`Locale.languageCode`), system brightness (`Brightness`), `MediaQuery.textScalerOf(context)`, and `MediaQuery.disableAnimationsOf(context)`.
- **User interactions:** bottom `NavigationBar` tab selection (`Servers`, `Sessions`, `Settings`), quick 1-tap top-bar theme toggle, Settings preference chips (`App Language`, `App Theme`, `Terminal Theme`), and `Back to Servers` action on unknown routes.

## Output

- **UI screens & shell:** `AppShellScaffold` (`AppBar` + quick theme toggle + 3-tab `NavigationBar`), `ServersShellView`, `SessionsShellView`, `SettingsShellView` (with live `LtrBoundary`-wrapped terminal theme preview swatch), and localized `RouteErrorScreen`.
- **Theme & directionality:** `ThemeData` built via `AppTheme.fromTokens(...)` with Light/Dark `AppColorTokens` and independent `TerminalThemeTokens` (all 5 built-in presets with 16 ANSI colors); `TextDirection.rtl` for Arabic and `TextDirection.ltr` for English, with `LtrBoundary` forcing LTR subtrees.
- **State emitted:** `AsyncNotifier<AppPreferences>` (`appPreferencesControllerProvider`) updating immediately and persisting changes via `AppPreferencesRepository`.
- **Local writes:** non-secret UI preference keys only via `SharedPreferencesAppPreferencesRepository`.
- **Branding assets:** Concept B ("Pure Prompt") SVG master and Android Adaptive/monochrome launcher icons under `com.mix_code.ssh_manager`.

## Flow

1. `lib/main.dart` initializes Flutter bindings, loads `SharedPreferences`, constructs `SharedPreferencesAppPreferencesRepository`, preloads `AppPreferences`, and wraps `SshManagerApp` in `ProviderScope` overrides.
2. `SshManagerApp` watches `appPreferencesControllerProvider` and `goRouterProvider`, resolves `ThemeMode`, builds Light/Dark `ThemeData` using `AppTheme` and the active `TerminalThemeId`, resolves `Locale` via `resolveLanguageCode`, and mounts `MaterialApp.router` with `GlobalMaterialLocalizations.delegates` from `package:material_ui/material_ui.dart`.
3. `goRouterProvider` serves a single stable `GoRouter` with `StatefulShellRoute.indexedStack` across `/servers`, `/sessions`, and `/settings`, plus `errorBuilder` → `RouteErrorScreen`.
4. User selections in `AppShellScaffold` or `SettingsShellView` invoke `AppPreferencesController` methods → update `AsyncData<AppPreferences>` state (value-equality guarded) → persist via `AppPreferencesRepository.save(...)`.

## Files

- `l10n.yaml` - Configures Flutter `gen-l10n` directly into `lib/l10n/` (no `synthetic-package`).
- `pubspec.yaml` - Declares `flutter_riverpod`, `go_router`, `shared_preferences`, `flutter_localizations`, `intl`, `material_ui`, and `flutter: generate: true`.
- `assets/branding/app_logo.svg` - Master Concept B ("Pure Prompt") vector logo.
- `android/app/build.gradle.kts` - Sets `namespace` & `applicationId = "com.mix_code.ssh_manager"` and pins `minSdk = 29`.
- `android/app/src/main/kotlin/com/mix_code/ssh_manager/MainActivity.kt` - Relocated default `FlutterActivity` (migrates to `FlutterFragmentActivity` in Stage 2).
- `android/app/src/main/res/drawable/ic_launcher_background.xml` - Solid Zinc-950 (`#09090B`) adaptive background.
- `android/app/src/main/res/drawable/ic_launcher_foreground.xml` - Pure Prompt (`>_`) adaptive foreground centered inside the 66% safe zone.
- `android/app/src/main/res/drawable/ic_launcher_monochrome.xml` - Single-color themed/notification-ready `>_` layer.
- `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml` - Adaptive launcher icon descriptor.
- `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml` - Round adaptive launcher icon descriptor.
- `android/app/src/main/res/mipmap-*/ic_launcher.png` - Regenerated Concept B fallback PNGs (`mdpi`–`xxxhdpi`).
- `lib/main.dart` - App entrypoint preloading preferences into `ProviderScope`.
- `lib/l10n/app_en.arb` - English template localization strings.
- `lib/l10n/app_ar.arb` - Arabic localization strings including 6-form CLDR pluralization (`activeSessionCount`).
- `lib/l10n/app_localizations.dart` - Generated localization entrypoint.
- `lib/l10n/app_localizations_en.dart` - Generated English localizations.
- `lib/l10n/app_localizations_ar.dart` - Generated Arabic localizations.
- `lib/core/preferences/app_locale.dart` - Pure-Dart `AppLocale` enum (`system`, `en`, `ar`) and `resolveLanguageCode`.
- `lib/core/preferences/app_theme_preference.dart` - Pure-Dart `AppThemePreference` enum (`system`, `light`, `dark`).
- `lib/core/preferences/terminal_theme_id.dart` - Pure-Dart `TerminalThemeId` enum (`dark`, `light`, `dracula`, `nord`, `one_dark`).
- `lib/core/preferences/app_preferences.dart` - Immutable versioned `AppPreferences` model (`copyWith`, `fromJson`/`toJson`, `==`/`hashCode`).
- `lib/core/preferences/app_preferences_repository.dart` - Pure-Dart `AppPreferencesRepository` interface.
- `lib/app/preferences/shared_preferences_app_preferences_repository.dart` - `shared_preferences` adapter for non-secret UI prefs.
- `lib/app/bootstrap/app_preferences_providers.dart` - Riverpod dependency providers and `AppPreferencesController`.
- `lib/app/navigation/app_routes.dart` - Active and reserved route constants (`AppRoutes`).
- `lib/app/navigation/app_router.dart` - Single stable `Provider<GoRouter>` and `createAppRouter`.
- `lib/app/theme/app_theme.dart` - Token-driven `AppTheme.fromTokens(...)` factory (`light` / `dark`).
- `lib/app/app.dart` - Root `SshManagerApp` widget (`MaterialApp.router`).
- `lib/app/shell/app_shell_scaffold.dart` - Persistent 3-tab `NavigationBar` shell with quick 1-tap theme toggle.
- `lib/app/shell/servers_shell_view.dart` - Minimal Stage 1 Servers empty-state shell.
- `lib/app/shell/sessions_shell_view.dart` - Minimal Stage 1 Sessions empty-state shell using CLDR plural string.
- `lib/app/shell/settings_shell_view.dart` - Language, App Theme, and independent Terminal Theme controls with `LtrBoundary` preview swatch.
- `lib/app/shell/route_error_screen.dart` - Localized unknown-route fallback screen.
- `lib/shared/design_system/tokens/app_color_tokens.dart` - Light/Dark Neutral Zinc/Slate + Blue `ThemeExtension`.
- `lib/shared/design_system/tokens/app_spacing_tokens.dart` - 4dp spacing scale `ThemeExtension`.
- `lib/shared/design_system/tokens/app_radius_tokens.dart` - Radius `ThemeExtension`.
- `lib/shared/design_system/tokens/app_sizing_tokens.dart` - Touch-target, control height, and icon size `ThemeExtension`.
- `lib/shared/design_system/tokens/app_motion_tokens.dart` - Hybrid tactile motion tokens and Reduce Motion helpers.
- `lib/shared/design_system/tokens/terminal_theme_tokens.dart` - 5 built-in terminal themes (16 ANSI colors each).
- `lib/shared/design_system/tokens/design_system_context.dart` - `BuildContext` token getters (`context.colors`, `spacing`, `radii`, `sizing`, `motion`, `terminalTheme`).
- `lib/shared/design_system/components/app_button.dart` - 48dp asymmetric-padding button with `0ms` touch-down press-scale and Reduce Motion support.
- `lib/shared/design_system/components/app_surface_card.dart` - Surface-shift card (border only for `selected`).
- `lib/shared/design_system/components/app_empty_state.dart` - Scroll-safe empty-state layout resilient to 2.0x text scaling and RTL.
- `lib/shared/design_system/components/ltr_boundary.dart` - Forces LTR directionality regardless of app locale.

## What it touches

- `pubspec.yaml` / `pubspec.lock` (direct dependencies: `flutter_riverpod`, `go_router`, `shared_preferences`, `flutter_localizations`, `intl`).
- `android/app/build.gradle.kts`, `android/app/src/main/kotlin/`, and `android/app/src/main/res/`.
- `shared_preferences` storage keys: `prefs_schema_version`, `app_locale`, `app_theme`, `terminal_theme`.
- Architecture decisions: [ADR-0001](architecture/adr/0001-state-management-riverpod.md)–[ADR-0007](architecture/adr/0007-preferences-boundary-and-testing-foundation.md).
- Does **not** touch `AndroidManifest.xml` permissions, Drift/SQLite, secure storage, App Lock, SSH, terminal emulation, or deferred Phase B (SFTP).

## Tests

- `test/helpers/in_memory_app_preferences_repository.dart` - Deterministic fake `AppPreferencesRepository` for unit/widget tests.
- `test/helpers/test_app.dart` - Shared `pumpSshManagerApp` and `pumpThemedWidget` helpers (with `settle` toggle for indeterminate spinners).
- `test/core/preferences/app_preferences_test.dart` - Enum round-trips, unknown-value `FormatException`, `resolveLanguageCode`, `AppPreferences` JSON round-trip, defaults, invalid types, `copyWith`, equality.
- `test/app/preferences/shared_preferences_app_preferences_repository_test.dart` - Empty defaults, simulated cold-restart persistence across instances, unknown persisted enum recovery.
- `test/app/bootstrap/app_preferences_controller_test.dart` - `ProviderContainer.test` load, update, identical-value skip, and `toggleLightDark`.
- `test/shared/design_system/tokens_test.dart` - WCAG AA contrast ratio checks, token `copyWith`/`lerp`, all 5 terminal themes (16 ANSI colors), `AppTheme.fromTokens`, Reduce Motion helpers.
- `test/shared/design_system/app_button_test.dart` - 48dp parity across primary/outlined, asymmetric & icon-side padding, `0ms` press-scale & Reduce Motion bypass, loading tap lock & RTL tap.
- `test/shared/design_system/app_empty_state_test.dart` - 2.0x text scaling & Arabic RTL without overflow.
- `test/app/navigation/app_router_test.dart` - Initial `/servers`, 3-tab branch switching, unknown-route fallback & recovery, native dialog overlay.
- `test/app/app_shell_test.dart` - Quick top-bar theme toggle + persistence, Arabic RTL independent of English device locale, `LtrBoundary` invariance, independent terminal theme switching, 6-form Arabic CLDR plurals, 2.0x text scale & Reduce Motion.

## Notes

- **WCAG AA hex refinements synced with ADR-0005:** During Stage 1 contrast verification, Light `mutedForeground` was darkened from `#71717A` to `#52525B` (zinc-600, ≥ 6.8:1 on `#F4F4F5`/`#FFFFFF`), Dark `onAccent` was set to `#09090B` (≥ 5.4:1 on `#3B82F6`), and Dark `destructive` was set to `#DC2626` (≥ 4.6:1 with `#FAFAFA`).
- **Windows Developer Mode note:** `flutter pub get` resolved and updated `pubspec.lock`/`.dart_tool/` cleanly, but emitted a warning at the end about Windows symlink support for desktop plugins (`start ms-settings:developers`). This does not affect Android builds or unit/widget tests, but enabling Developer Mode is recommended if Windows desktop builds are ever needed.
- **Android debug build note (Windows file locking):** Default multi-ABI `flutter build apk --debug` hit transient Windows file-lock errors on `:jni:configureCMakeDebug` (`C:\dev\pub-cache\...\metadata_generation_command.txt`) and `:shared_preferences_android:compileDebugKotlin` incremental `.tab` cache close. Building with `flutter build apk --debug --target-platform android-arm64 --android-project-arg=kotlin.incremental=false` succeeded cleanly (`build\app\outputs\flutter-apk\app-debug.apk`). Adding Windows Security exclusions for `E:\work\flutter\ssh_manager` and `C:\dev\pub-cache` (or disabling Kotlin incremental compilation locally) avoids this contention during multi-ABI builds.
- **No secrets or relational records:** `shared_preferences` is strictly limited to non-secret UI preferences; Stage 2 introduces Drift (`ADR-0008`) and Keystore secure storage (`ADR-0009`).
- **Theme swapping:** Replace or add presets solely in `lib/shared/design_system/tokens/app_color_tokens.dart` — zero hard-coded `Color(0x...)` or `Colors.*` exist in `lib/app/shell/` or `lib/shared/design_system/components/`.
- **Changed in v0.1.0:** Stage 2 registered the `/lock` route inside `app_router.dart` using `refreshListenable` + `redirect` (with `initialAppLockStateProvider` fallback while `AppLockController` initializes), added `WidgetsBindingObserver` lifecycle tracking in `app.dart`, preloaded `AppDatabase`/`AppLockState` in `main.dart`, and added the **App Lock** control card inside `SettingsShellView`. See [docs/app_lock.md](app_lock.md).
- **Changed in v0.1.0:** Stage 3 registered `/servers/new`, `/servers/import-config`, `/keys`, `/servers/:serverId`, and `/servers/:serverId/edit` on `rootNavigatorKey` (static paths before parameterized routes), wired `ServersShellView` to `ServersListScreen`, added an **SSH Key Library** card to `SettingsShellView`, and added reusable `AppStatusBadge`. See [docs/servers.md](servers.md), [docs/ssh_connection.md](ssh_connection.md), and [docs/ssh_keys.md](ssh_keys.md).
- **Changed in v0.1.0:** Stage 4 registered `/templates`, `/templates/new`, `/templates/:templateId/edit`, `/servers/:serverId/projects`, `/servers/:serverId/projects/new`, `/servers/:serverId/projects/:projectId/edit`, and `/servers/:serverId/projects/:projectId` on `rootNavigatorKey` and added a **Project Templates** card to `SettingsShellView`. See [docs/projects.md](projects.md) and [docs/project_templates.md](project_templates.md).
- **Changed in v0.1.0:** Stage 5 registered `/servers/:serverId/projects/:projectId/terminal` (`ProjectTerminalScreen`) on `rootNavigatorKey`. See [docs/terminal_session.md](terminal_session.md).
- **Changed in v0.1.0:** Stage 6 added `maxActiveSessions` (`1–15`, default `5`) to `AppPreferences` / `SettingsShellView`, wired `SessionsShellView` to `ActiveSessionsScreen`, added `PopScope` exit warning in `AppShellScaffold`, added lifecycle hooks in `app.dart`, and supported `?tabId=` on `AppRoutes.projectTerminal`. See [docs/active_sessions.md](active_sessions.md) and [docs/background_sessions.md](background_sessions.md).
- **Changed in v0.1.0:** Stage 7 added `hapticsEnabled` and `commandRiskLevel` (`off`/`high_only`/`standard`/`strict`) to `AppPreferences` / `SettingsShellView`, registered `/shortcuts` (`GlobalShortcutsScreen`), and added `AppHaptics` (`appHapticsProvider`). See [docs/shortcuts.md](shortcuts.md) and [docs/command_safety_and_history.md](command_safety_and_history.md).
