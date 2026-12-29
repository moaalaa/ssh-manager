# Mandatory App Lock

- **Version added:** v0.1.0
- **Status:** active

## Summary

Implements mandatory first-launch App Lock setup and unlock gating (`ADR-0009`): biometric authentication via `local_auth` v3 (`FlutterFragmentActivity` + `BiometricPrompt`) with an app-managed 4–8 digit fallback PIN hashed using Argon2id, progressive failed-attempt cooldown (never auto-wiping user data), configurable inactivity auto-lock timeouts, Settings controls, and screen-scoped `FLAG_SECURE` protection.

## Input

- **Initial setup (`AppLockSetupScreen`):** 4–8 digit PIN, confirm PIN, optional biometric toggle (shown only when device reports `BiometricAvailability.available`), and `AppLockTimeout` (`immediately`, `30_seconds`, `1_minute`, `5_minutes`, `15_minutes`).
- **Unlock (`AppLockScreen`):** PIN entry or biometric prompt trigger (`localizedReason`).
- **Lifecycle events:** `AppLifecycleState.paused`/`hidden` and `AppLifecycleState.resumed` observed in `SshManagerApp`.
- **Settings updates (`SettingsShellView`):** inactivity timeout change, biometric toggle, or **Lock Now**.

## Output

- **Routing gate:** `go_router` redirects any route to `/lock` whenever `AppLockState.requiresLockRoute` is `true` (`needsSetup` or `locked`), and returns to `/servers` upon unlock, using `refreshListenable` without recreating `GoRouter`.
- **Storage writes:** Argon2id `PinHashRecord` JSON written exclusively to `SecretStore` (`app_lock_pin_verifier`); non-secret `AppLockConfig` written to Drift (`app_lock_configs`).
- **Screen protection:** `SensitiveScreenGuard` enables Android `FLAG_SECURE` only while `AppLockSetupScreen` or `AppLockScreen` is mounted.
- **Progressive cooldown feedback:** attempts 1–4 report incorrect PIN; 5th failure locks for `30s`; 6th locks for `1m`; 7th+ locks for `5m`. Never auto-wipes user data.

## Flow

1. `lib/main.dart` preloads `AppLockConfig` and `BiometricAvailability` into `initialAppLockStateProvider` (`needsSetup` if unconfigured, `locked` if configured).
2. `goRouterProvider` listens to `appLockControllerProvider` (and falls back to `initialAppLockStateProvider` while loading) and redirects via `refreshListenable`.
3. `AppLockSetupScreen` / `AppLockScreen` delegate user actions to `AppLockController` → `AppLockService` → `PinHasher` / `SecretStore` / `AppLockConfigRepository` / `BiometricAuthenticator`.
4. `SshManagerApp` records background timestamps on `paused`/`hidden` and calls `handleAppResumed()`, locking only when elapsed inactivity meets or exceeds the configured `AppLockTimeout` (`immediately` always locks on resume).

## Files

- `lib/features/app_lock/domain/biometric_authenticator.dart` - Pure-Dart biometric enums and interface.
- `lib/features/app_lock/domain/app_lock_service.dart` - Pure-Dart setup, PIN validation, Argon2id verification, progressive cooldown, biometric delegation, and timeout evaluation.
- `lib/features/app_lock/data/local_auth_biometric_authenticator.dart` - `local_auth` `3.0.4` adapter with structured `LocalAuthException` mapping.
- `lib/features/app_lock/presentation/app_lock_providers.dart` - Riverpod 3 infrastructure providers, `AppLockState`, `AppLockRouterRefreshNotifier`, and `AppLockController`.
- `lib/features/app_lock/presentation/sensitive_screen_guard.dart` - Scoped `FLAG_SECURE` wrapper widget.
- `lib/features/app_lock/presentation/app_lock_setup_screen.dart` - Unskippable setup screen with temporary PIN reveal (`SecretRevealController`).
- `lib/features/app_lock/presentation/app_lock_screen.dart` - Unskippable unlock screen with cooldown notice and biometric fallback.
- `lib/app/navigation/app_router.dart` - Registers `/lock` and attaches `refreshListenable` + `redirect`.
- `lib/app/app.dart` - Observes `AppLifecycleState` to trigger timeout checks.
- `lib/app/shell/settings_shell_view.dart` - Adds App Lock timeout, biometrics toggle, and **Lock Now** controls.
- `lib/main.dart` - Preloads DB, `SecretStore`, biometrics, and initial `AppLockState`.
- `android/app/src/main/AndroidManifest.xml` - Adds `android.permission.USE_BIOMETRIC`.
- `android/app/src/main/kotlin/com/mix_code/ssh_manager/MainActivity.kt` - Extends `FlutterFragmentActivity` for `BiometricPrompt`.

## What it touches

- `lib/l10n/app_en.arb` & `lib/l10n/app_ar.arb` (and generated `lib/l10n/app_localizations*.dart`).
- `docs/local_persistence.md` (`AppLockConfigRepository`) and `docs/secure_storage.md` (`SecretStore`, `PinHasher`, `SensitiveScreenGuard`).
- `lib/app/navigation/app_router.dart`, `lib/app/app.dart`, `lib/app/shell/settings_shell_view.dart`.
- `pubspec.yaml` (`local_auth: ^3.0.0`).

## Tests

- `test/helpers/fake_clock.dart`, `fake_secret_store.dart`, `fake_biometric_authenticator.dart`, `fake_screen_security_service.dart`, `fake_app_private_directory.dart` - Deterministic test doubles.
- `test/features/app_lock/domain/app_lock_service_test.dart` - PIN validation, Argon2id storage, unavailable-biometric fallback, `30s → 1m → 5m` cooldown progression, counter reset, no auto-wipe, biometric unlock, and all 5 inactivity timeouts.
- `test/features/app_lock/presentation/app_lock_flow_test.dart` - Mandatory setup redirect, `FLAG_SECURE` strictly scoped to `/lock`, unlock to `/servers`, 5-failure cooldown UI, biometric unlock fallback, and Arabic RTL setup rendering.

## Notes

- **Unskippable by design:** Both `/lock` screens wrap `Scaffold` in `PopScope(canPop: false)` and omit back navigation so users cannot bypass setup or unlock.
- **No automatic data wipe:** Repeated failed PIN attempts trigger progressive cooldowns (`30s → 1m → 5m`) while preserving all stored keys and configuration.
- **Biometrics note:** On devices without enrolled biometrics (`notEnrolled` or `unavailable`), biometric UI is hidden and PIN-only lock is enforced cleanly.
