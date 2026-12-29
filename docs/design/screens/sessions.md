# Active Sessions, Terminal Tabs & App Exit Warning — Screen Specification

- **Status:** Active specification for Stage 6 (`SSHM-15`)
- **Source requirements:** [Product Requirements §5.4–5.8](../../idea/README.md)
- **Design contract:** [Design System](../design-system.md), [ADR-0011](../../architecture/adr/0011-terminal-renderer-limits-and-command-history.md), [ADR-0012](../../architecture/adr/0012-background-sessions-notifications-haptics-and-screen-specs.md)

This specification defines the 3 user-facing surfaces delivered in Stage 6 using the 11-point template from [README.md](README.md).

---

## 1. Active Sessions (`/sessions`, via `SessionsShellView`)

1. **Purpose & user task:** Global registry view listing every live or connecting SSH PTY session across all Servers, Projects, and Tabs; lets users jump directly back to any active session or disconnect sessions manually (including when freeing a slot at the concurrency limit).
2. **Entry / exit routes:** Root shell tab `/sessions` inside `StatefulShellRoute.indexedStack`. Tapping a card pushes `/servers/:serverId/projects/:projectId/terminal?tabId=<tabId>` onto `rootNavigatorKey`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** Vertical `ListView` with safe horizontal screen padding, header card showing pluralized `activeSessionCount(count)` + `active / max` badge and honest Android background/battery limitation note, followed by spaced `AppSurfaceCard` session items.
4. **Components:** `AppSurfaceCard`, `AppEmptyState`, `AppStatusBadge`, `AppButton`, `LtrBoundary`.
5. **Data displayed & owner:** `List<ActiveSessionEntry>` streamed from the app-wide `SessionRegistry` (`activeSessionsStreamProvider`) plus `maxActiveSessions` from `AppPreferences`. Each card displays Server name, Project name, Tab name, `LtrBoundary` current working path, truthful `AppStatusBadge` state, and a manual Disconnect button.
6. **Actions, validation & side effects:** Tap card → open owning Project Terminal focused on `tabId`. Tap Disconnect → cleanly closes that tab's PTY session (updates foreground service notification or stops service when active count hits `0`).
7. **States:** Empty (`No active SSH sessions` with truthful count), populated, connecting/connected/running/disconnected states.
8. **Back behavior & state preservation:** Preserves list & tab navigation cleanly via `StatefulShellRoute.indexedStack`.
9. **Accessibility, localization & RTL/LTR:** EN/AR strings including 6-form Arabic CLDR `activeSessionCount`; paths inside `LtrBoundary`; `48dp` touch targets.
10. **Responsive behavior:** Single-column scrolling layout with wrapping badges safe at `2.0x` text scale.
11. **Key tests:** Empty state, populated session card displaying Server/Project/Tab/status, tapping card navigates to `?tabId=`, disconnecting removes session and updates count.

---

## 2. Terminal Tabs Management (inside `ProjectTerminalScreen`)

1. **Purpose & user task:** Create, switch, rename, reorder (`Move Left` / `Move Right`), and close independent Terminal Tabs inside a Project, where each Tab owns its own SSH shell session, Command Input draft, and persisted current path.
2. **Entry / exit routes:** Horizontal tab strip docked directly beneath `ProjectTerminalScreen`'s `AppBar`. Native `showDialog` handles New Tab path choice, Rename, Close Confirmation (when command is running), and Session Limit Reached alerts.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** Compact `44–48dp` horizontal scrollable pill strip inside `LtrBoundary`, showing each Tab's name, status dot/color, active highlight, context menu / rename+reorder actions, `×` close control, and trailing `+` New Tab button.
4. **Components:** Horizontal `ListView`/`SingleChildScrollView`, `PopupMenuButton`, `AlertDialog`, `AppButton`, `LtrBoundary`.
5. **Data displayed & owner:** Persisted `List<TerminalTab>` metadata (ID, name, order, current path, optional font/scrollback overrides, active flag) owned by `SessionRegistry` + `TerminalTabRepository`. Terminal output and shell process state are NEVER persisted.
6. **Actions, validation & side effects:**
   - **Create Tab (`+`):** Defaults to creating tab's **Last Used Path** with an explicit **Project Path** choice.
   - **Switch Tab:** Preserves independent live PTY session AND independent Command Input draft text per tab.
   - **Close Tab:** Closes immediately if idle; opens native confirmation dialog ONLY when `isTabRunningCommand(tabId)` is `true`.
   - **Connect at limit:** Blocks opening a new session with `SessionLimitReachedException`, shows a dialog explaining no existing session was evicted, and links directly to `/sessions`.
   - **App restart:** Saved tabs reopen as brand-new **disconnected** sessions (never claims to restore prior remote shell processes).
7. **States:** Active/inactive tab, connecting/connected/running indicator, limit-reached dialog, close-confirmation dialog.
8. **Back behavior & state preservation:** Navigating back out of `ProjectTerminalScreen` leaves active sessions running in `SessionRegistry` so users can switch Projects or return later without disconnecting.
9. **Accessibility, localization & RTL/LTR:** Dialogs localized EN/AR; tab strip, paths, and terminal workspace remain strictly LTR via `LtrBoundary`.
10. **Responsive behavior:** Horizontally scrollable tab strip handles many tabs and `2.0x` text scale cleanly.
11. **Key tests:** Create/rename/reorder/switch tabs preserving independent drafts, idle direct close vs running confirmation dialog, session limit alert with zero auto-eviction.

---

## 3. App Exit Warning Dialog (via `PopScope` in `AppShellScaffold`)

1. **Purpose & user task:** Prevent accidental dismissal while live SSH sessions are active by warning the user that closing the app may terminate active connections and running commands.
2. **Entry / exit routes:** Native modal `AlertDialog` triggered when attempting to pop/exit the root shell while `sessionRegistry.hasActiveSessions` is `true`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `AlertDialog` with warning icon/title, truthful explanation (also noting Android OS/battery limits), **Stay in App** (default safe action), and destructive **Close & Exit** (`SystemNavigator.pop()`).
4. **Components:** `PopScope`, `AlertDialog`, `AppButton`.
5. **Data displayed & owner:** Live `hasActiveSessions` / active count from `SessionRegistry`.
6. **Actions, validation & side effects:** Stay keeps user in app with sessions untouched; Close & Exit allows system exit.
7. **States:** Bypassed immediately when zero sessions are active (`canPop: true`); shown whenever `>= 1` session is active.
8. **Back behavior & state preservation:** Cancelling keeps sessions alive.
9. **Accessibility, localization & RTL/LTR:** Localized EN/AR strings, clear destructive emphasis.
10. **Responsive behavior:** Wraps cleanly on compact screens and `2.0x` text scale.
11. **Key tests:** Exit warning appears when a session is active, stays in app on cancel, and exits cleanly when zero sessions are active.
