# Interactive SSH Terminal Session

- **Version added:** v0.1.0
- **Status:** active

## Summary

Delivers the Stage 5 interactive SSH PTY Terminal core (`ADR-0011`, `docs/design/screens/terminal.md`): connects directly to a server's default Login Shell over `dartssh2` PTY, renders ANSI output in `xterm3` (`maxLines: 5000`, memory-only, never persisted), enforces host-key verification before authenticating, provides a Warp-inspired persistent multiline Command Input + custom modifier/arrow toolbar (`Ctrl`/`Alt` arm-and-reset), and reports truthful connection and disconnect states (never claiming a disconnected running command succeeded or resumed).

## Input

- **Route arguments:** `serverId`, `projectId` (`/servers/:serverId/projects/:projectId/terminal`).
- **Configuration reads:** `Project` & `Server` metadata from Drift; transient password/key bytes from `ServerCredentialStore` / `SshKeyLibraryService`.
- **User input:** Multiline Command Input (`Enter` executes, `Shift+Enter` inserts newline on external keyboard), toolbar keys (`Ctrl`, `Alt`, `Esc`, `Tab`, `←`, `↑`, `↓`, `→`), direct `xterm3` terminal input, font-size controls, Connect/Reconnect/Disconnect actions.

## Output

- **Screen:** `ProjectTerminalScreen` wrapped in `LtrBoundary` (always LTR under Arabic RTL locale).
- **PTY writes:** UTF-8 commands (`\r`), encoded `Ctrl`/`Alt` modifiers, VT100 toolbar sequences, initial `cd '<escaped>'`, and dynamic `(cols, rows)` resize events.
- **Transient memory only:** `TerminalOutputBuffer` and `xterm3` `Terminal(maxLines: 5000)` hold output strictly in memory; zero output is persisted to SQLite or disk.
- **State emitted:** `TerminalSessionState` stream (`disconnected`, `connecting`, `connected`, `runningCommand`, `commandSucceeded`, `commandFailed`, `timedOut`, `connectionLost`, `failed`).

## Flow

1. `ProjectTerminalScreen` builds a transient `SshConnectionRequest` via `buildTerminalConnectionRequest`.
2. `TerminalSessionController.connect` validates host trust via `HostTrustVerifier` inside `onVerifyHostKeyBlob` before authenticating.
3. `DartSshPtyTransport` opens the server's default Login Shell (`xterm-256color`) and streams `stdout` + `stderr` into `TerminalOutputBuffer` and `xterm.Terminal.write`.
4. Disconnecting during a running command sets `phase = connectionLost` and `interruptedRunningCommand = true`, displaying an honest warning that the previous shell ended and was not restored.
5. Reconnecting opens a brand-new PTY shell with an incremented `sessionGeneration`.

## Files

- `lib/features/terminal/domain/terminal_session_state.dart` - `TerminalSessionPhase`, `TerminalDisconnectReason`, and immutable `TerminalSessionState`.
- `lib/features/terminal/domain/terminal_input_encoder.dart` - `TerminalToolbarKey`, modifier encoding, command submission, and POSIX `cd` escaping.
- `lib/features/terminal/domain/terminal_output_buffer.dart` - Bounded memory-only scrollback line buffer (`1,000–25,000`, default `5,000`).
- `lib/features/terminal/domain/terminal_pty_channel.dart` - Pure-Dart `TerminalPtySession`, `TerminalPtyOpenResult`, and `TerminalPtyTransport`.
- `lib/features/terminal/domain/terminal_session_controller.dart` - Pure-Dart session state machine with honest disconnect semantics and secret redaction.
- `lib/features/terminal/data/dartssh2_pty_transport.dart` - `dartssh2` `4.5.1` PTY Login Shell adapter with isolate-offloaded key parsing.
- `lib/features/terminal/presentation/terminal_theme_mapper.dart` - Maps all 5 built-in `TerminalThemeTokens` presets to `xterm3`'s `TerminalTheme`.
- `lib/features/terminal/presentation/terminal_providers.dart` - Riverpod PTY transport & target loader providers.
- `lib/features/terminal/presentation/project_terminal_screen.dart` - Interactive Terminal screen with `LtrBoundary`, `xterm3` `TerminalView`, toolbar, and multiline Command Input.

## What it touches

- `pubspec.yaml` (`xterm3: ^6.4.0`).
- `app_routes.dart` / `app_router.dart` (`/servers/:serverId/projects/:projectId/terminal`).
- `projects_list_screen.dart` and `project_details_screen.dart`.
- `HostTrustVerifier`, `showHostTrustDialog`, `DiagnosticRepository`, `SecretRedactor`.
- Does **not** include multiple tabs or background session registry (Stage 6), shortcuts bottom sheet / autocomplete / output search / dangerous command warnings (Stage 7), or Phase B / SFTP.

## Tests

- `test/features/terminal/domain/terminal_input_encoder_test.dart` - Toolbar keys, `Ctrl`/`Alt` arm-and-reset encoding, command submission, and POSIX `cd` escaping.
- `test/features/terminal/domain/terminal_output_buffer_test.dart` - `1,000–25,000` clamping, oldest-line eviction, and `droppedLineCount`.
- `test/features/terminal/domain/terminal_session_controller_test.dart` - Trust gate, changed-fingerprint block, `Ctrl+C` reset, resize forwarding, disconnect-during-running-command regression, and fresh-shell reconnect.
- `test/features/terminal/presentation/project_terminal_screen_test.dart` - All 5 terminal theme mappings, Arabic RTL `LtrBoundary` invariance, trust dialog connect flow, ANSI output, multiline submit, and honest disconnect banner.
- `test/helpers/fake_terminal_pty_transport.dart` - Deterministic fake PTY transport/session.

## Notes

- **Security-hardened `xterm3` defaults:** `allowRemoteResize: false` and `onClipboardQuery: null` (no automatic OSC 52 clipboard reads).
- **Licensing note:** `xterm3` `6.x` is licensed under AGPL-3.0-or-later (per pub.dev); review before proprietary release distribution.
- **Changed in v0.1.0:** Stage 6 connected `ProjectTerminalScreen` to the global `SessionRegistry` and `TerminalEmulatorCache`, added OSC 133 `D` command-completion and OSC 7 / `cd` working-directory parsing, per-tab `draftCommandInput`, multi-tab bar, `SessionLimitReachedException` dialog, and `ConnectionBehavior.autoConnect` handling. See [docs/terminal_tabs.md](terminal_tabs.md), [docs/active_sessions.md](active_sessions.md), and [docs/background_sessions.md](background_sessions.md).
- **Changed in v0.1.0:** Stage 7 added Shortcuts Bottom Sheet, Autocomplete strip, inline LTR output search (`xterm3` `Terminal.search` + `setSearchHighlights`), Copy/Paste (multiline-safe, never auto-executes), Project Command History (insert-only, 500-entry FIFO, skips no-echo/password prompts), Dangerous Command warnings (identifying Server & Project with extra confirmation for high risk), and `AppHaptics`. See [docs/shortcuts.md](shortcuts.md), [docs/terminal_autocomplete.md](terminal_autocomplete.md), [docs/terminal_search_and_clipboard.md](terminal_search_and_clipboard.md), and [docs/command_safety_and_history.md](command_safety_and_history.md).
