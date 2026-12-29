# Background Sessions, Foreground Service & Notifications

- **Version added:** v0.1.0
- **Status:** active

## Summary

Implements the Stage 6 Android background execution strategy (`ADR-0012`): a thin native Kotlin `SshSessionForegroundService` (`android:foregroundServiceType="specialUse"`), dual `NotificationChannel`s (`ssh_active_sessions` and `ssh_command_completion`), foreground suppression of command-completion notifications, per-Project notification gating, and an honest app-exit warning dialog when SSH sessions are active.

## Input

- **App lifecycle events:** `WidgetsBindingObserver.didChangeAppLifecycleState` (`paused`/`hidden` → backgrounded; `resumed` → foregrounded).
- **Session events:** Active session count changes and shell-reported OSC 133 `D` command completions.
- **Preferences/flags:** `Project.notifyOnCommandComplete` and Android 13+ `POST_NOTIFICATIONS` permission state.

## Output

- **Android Foreground Service:** `SshSessionForegroundService` started/updated while `activeSessionCount > 0` and stopped when `0`.
- **Notifications:** Command-completion notifications containing `Project · Tab` identity posted **only** when `isAppInBackground == true` AND `project.notifyOnCommandComplete == true`.
- **App-exit warning:** `PopScope` dialog inside `AppShellScaffold` warning before closing while sessions are active.

## Files

- `android/app/src/main/AndroidManifest.xml` - Declares `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_SPECIAL_USE`, `POST_NOTIFICATIONS`, and `SshSessionForegroundService` with `PROPERTY_SPECIAL_USE_FGS_SUBTYPE`.
- `android/app/src/main/kotlin/com/mix_code/ssh_manager/SshSessionForegroundService.kt` - Native `specialUse` Foreground Service and dual notification channel setup.
- `android/app/src/main/kotlin/com/mix_code/ssh_manager/MainActivity.kt` - `MethodChannel('com.mix_code.ssh_manager/background_sessions')` and Android 13+ notification permission handler.
- `lib/features/sessions/domain/background_session_bridge.dart` - Pure-Dart platform bridge contract.
- `lib/features/sessions/data/method_channel_background_session_bridge.dart` - `MethodChannel` adapter safely ignoring `MissingPluginException` in tests/desktop.
- `lib/app/app.dart` - Wires lifecycle callbacks to `SessionRegistry`.
- `lib/app/shell/app_shell_scaffold.dart` - `PopScope` exit warning dialog while sessions are active.

## What it touches

- `SessionRegistry` (`handleAppBackgrounded`, `handleAppResumed`, FGS start/stop, notification gating).
- `TerminalSessionController` (OSC 133 `D` parsing and `notifyCommandCompleted`).

## Tests

- `test/features/sessions/domain/session_registry_test.dart` - Verifies foreground suppression, background delivery with Project + Tab identity, and FGS start/stop lifecycle.
- `test/helpers/fake_background_session_bridge.dart` - Deterministic fake bridge.

## Notes

- **Honest OS limitations:** Android OEM battery savers and OS memory pressure may still terminate backgrounded processes; SSH Manager never promises guaranteed background survival.
- **No separate isolate:** Running `SshSessionForegroundService` natively keeps all SSH sockets inside the main Flutter engine's single isolate.
