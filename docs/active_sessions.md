# Active Sessions Registry

- **Version added:** v0.1.0
- **Status:** active

## Summary

Provides the app-wide `SessionRegistry` tracking live SSH PTY sessions across all Servers, Projects, and Terminal Tabs (`Product Requirements §5.5`), enforcing the configurable concurrent-session cap (`1–15`, default `5`) with zero automatic eviction, keeping sessions alive across navigation, and surfacing live status on `/sessions` and `/servers`.

## Input

- **Preferences:** `maxActiveSessions` (`1–15`, default `5`, stored under `max_active_sessions` in `shared_preferences`).
- **Live session streams:** `TerminalSessionController` states across all registered tabs.

## Output

- **Screen:** `ActiveSessionsScreen` inside `SessionsShellView` (`/sessions`).
- **Cross-feature wiring:** Live `ServerConnectionStatusProvider` on `ServersListScreen`.
- **Route deep-link:** Tapping any session card navigates directly to `/servers/:serverId/projects/:projectId/terminal?tabId=<tabId>`.

## Flow

1. `SessionRegistry.connectTab` checks `activeOtherCount >= maxAllowed`; if exceeded, throws `SessionLimitReachedException` without disconnecting any existing session.
2. `ProjectTerminalScreen` catches `SessionLimitReachedException`, explains that existing sessions remain untouched, and offers direct navigation to `/sessions`.
3. Disconnecting or closing a session updates `activeSessionsStream`, Server status badges, and the Android Foreground Service notification.

## Files

- `lib/features/sessions/domain/active_session_entry.dart` - Immutable `ActiveSessionEntry` read model.
- `lib/features/sessions/domain/session_limit_exception.dart` - `SessionLimitReachedException`.
- `lib/features/sessions/domain/session_registry.dart` - App-wide pure-Dart registry and `ServerConnectionStatusProvider`.
- `lib/features/sessions/presentation/sessions_providers.dart` - Riverpod `sessionRegistryProvider`, `terminalEmulatorCacheProvider`, and `activeSessionsStreamProvider`.
- `lib/features/sessions/presentation/active_sessions_screen.dart` - Active Sessions tab screen.
- `lib/app/shell/sessions_shell_view.dart` - Shell tab wrapper rendering `ActiveSessionsScreen`.

## What it touches

- `AppPreferences` (`maxActiveSessions`), `SharedPreferencesAppPreferencesRepository`, `AppPreferencesController`, `SettingsShellView`.
- `servers_providers.dart` (`serverConnectionStatusProvider`).
- `app_routes.dart` / `app_router.dart` (`?tabId=` query parameter).

## Tests

- `test/features/sessions/domain/session_registry_test.dart` - Limit enforcement without auto-eviction, cross-project survival, and live Server status.
- `test/features/sessions/presentation/terminal_tabs_and_sessions_flow_test.dart` - Tab/session lifecycle flow.
