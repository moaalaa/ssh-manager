# Project Terminal — Screen Specification

- **Status:** Active specification for Stages 5–7 (`SSHM-15`)
- **Source requirements:** [Product Requirements §4.1–4.3, §5.1–5.14, §9.3](../../idea/README.md)
- **Design contract:** [Design System](../design-system.md), [ADR-0005](../architecture/adr/0005-ui-architecture-and-design-system.md), [ADR-0011](../architecture/adr/0011-terminal-renderer-limits-and-command-history.md)

This specification defines the **Project Terminal** screen using the 11-point template from [README.md](README.md), including Stage 6 multi-tab lifecycle and Stage 7 productivity surfaces (Shortcuts Bottom Sheet, Autocomplete strip, Output Search, Copy/Paste, Command History sheet, Dangerous Command warning dialog, and Haptics).

---

## Project Terminal (`/servers/:serverId/projects/:projectId/terminal`)

1. **Purpose & user task:** Central Warp-inspired interactive SSH PTY terminal for a Project, connecting directly from the Android device to the owning Server's default Login Shell with real ANSI rendering, resize, custom modifier/navigation toolbar, and persistent multiline command input.
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey` from `ProjectsListScreen` (card tap) or `ProjectDetailsScreen` (**Open Terminal**). Secondary action opens Project Details (`/servers/:serverId/projects/:projectId`). Host trust and passphrase prompts use native `showDialog`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` (`resizeToAvoidBottomInset: true`) wrapping the entire workspace in `LtrBoundary`:
   - **Top AppBar:** Project name, truthful `AppStatusBadge` connection state, Search toggle (`Key('terminal_search_toggle_button')`), Connect / Reconnect / Disconnect action, font-size decrease/increase icon buttons (`10–24pt`), and Project Details action.
   - **Optional Inline Output Search Bar (LTR):** Hidden until toggled; searches strictly inside the current tab's retained in-memory `xterm3` buffer with highlighted matches, match counter (`current / total`), Previous/Next navigation, and Close.
   - **Optional Status Banner:** Shown honestly on `connectionLost` (explicitly stating when a running command was interrupted and NOT restored), `failed`, `timedOut`, or untrusted/changed host key.
   - **Output Area (`Expanded`):** `xterm3` `TerminalView` backed by `Terminal(maxLines: 5000)` styled from `context.terminalTheme` (independent of app Light/Dark theme).
   - **Autocomplete Strip (contextual):** Shown above Command Input while typing when suggestions match (shell/project-type commands, paths, shortcuts, or history). Tapping inserts/completes at cursor without auto-executing.
   - **Custom Terminal Toolbar:** Horizontal scrollable pill strip above Command Input with `Ctrl` (toggle), `Alt` (toggle), `Esc`, `Tab`, `←`, `↑`, `↓`, `→`, plus productivity controls: **Shortcuts** (opens closed-by-default bottom sheet), **History** (Project-level insert-only history sheet), **Copy**, and **Paste** (multiline-safe, never auto-executes).
   - **Persistent Multiline Command Input:** Pinned bottom bar with `TextField` (`minLines: 1`, `maxLines: 5`) supporting external keyboard `Enter` execution and `Shift+Enter` newline, plus `48dp` Run/Send icon button. Submitting runs `CommandSafetyClassifier` and shows a warning/confirmation dialog identifying Server and Project when triggered.
4. **Components:** `LtrBoundary`, `AppStatusBadge`, `AppButton`, `xterm3` `TerminalView`, `showHostTrustDialog`, native passphrase `AlertDialog`.
5. **Data displayed & owner:** `Project` & `Server` configuration from Drift repositories; live transient `TerminalSessionState` owned by `TerminalSessionController`; strictly in-memory bounded scrollback output (never persisted to SQLite or disk).
6. **Actions, validation & side effects:** Connect opens a real PTY (`xterm-256color`) Login Shell after `HostTrustVerifier` verification and optional initial `cd '<remotePath>'`. `Ctrl` / `Alt` toggle on tap and automatically reset after the next keypress. Disconnecting closes the shell truthfully; reconnecting opens a fresh shell (`sessionGeneration` increments) and never claims to resume a prior remote process.
7. **States:** `disconnected`, `connecting`, `connected`, `runningCommand`, `commandSucceeded`, `commandFailed`, `timedOut`, `connectionLost` (with `interruptedRunningCommand` warning), `failed`, host-untrusted prompt, changed-fingerprint hard block, passphrase prompt.
8. **Back behavior & state preservation:** Pops cleanly back to the Projects list and disposes the Stage 5 single session controller cleanly. (Persistent multi-session background survival arrives in Stage 6.)
9. **Accessibility, localization & RTL/LTR:** Top-bar labels and status banners are localized in EN/AR; the entire terminal output, toolbar, and command input stay strictly **LTR** via `LtrBoundary` regardless of Arabic app locale.
10. **Responsive behavior:** `TerminalView` handles dynamic viewport resize (including keyboard open/close and orientation changes) and forwards updated `(cols, rows)` to the PTY channel.
11. **Key tests:** ANSI rendering in `xterm3` `TerminalView`, `LtrBoundary` under Arabic RTL, `Ctrl` toggle + `c` → `\x03` and auto-reset, multiline input + submit, external keyboard `Shift+Enter` vs `Enter`, disconnect-during-running-command warning banner + reconnect incrementing `sessionGeneration`, all 5 built-in terminal themes mapping cleanly.
