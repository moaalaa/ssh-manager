# Stage 6 — Terminal Tabs & Session Lifecycle

- **Status:** Completed (Pending User Acceptance)
- **User Accepted:** No

## Objective

Add independent terminal tabs per Project and reliable cross-project session management, including concurrency limits, app navigation behavior, and Android background lifecycle handling.

## Dependencies

- Stage 5 accepted.
- Android background execution, foreground-service, notification, and lifecycle approach accepted.
- Session maximum default confirmed.

## Scope & Deliverables

1. Implement persisted Terminal Tab metadata: stable ID, name, order, current path, per-tab settings, and active tab.
2. Each tab owns an independent SSH shell session and command input state.
3. New tabs default to the creating tab's last-used path, with an explicit Project Path alternative.
4. On reopening a Project, recreate saved tabs as new SSH sessions; never restore prior shell process state.
5. Implement rename, reorder, switch, create, and close; ask for confirmation only when a command is running.
6. Implement global Active Sessions registry across Servers/Projects/Tabs with status and navigation back to a session.
7. Enforce configurable active-session maximum. At limit, block opening a new session and ask the user to close one manually; never auto-disconnect an existing session.
8. Navigating between Projects does not automatically disconnect other sessions.
9. Implement Manual/Auto Connect behavior and reconnection policy based on each Project setting.
10. Implement Android background session strategy, required foreground service/notification, and app-exit warning, while documenting OS/battery limitations.
11. Send command-completion notifications only when app is backgrounded, per Project setting, with Project and Tab identity.

## Out of Scope

- SFTP sessions/transfers.
- Terminal productivity features assigned to Stage 7.
- Claiming guaranteed survival after OS process termination.

## Verification & Tests

- Unit tests for tab metadata persistence, session registry, concurrency limit, connection behavior, and app lifecycle transitions.
- Widget tests for tab operations, active sessions navigation, close confirmation, and session-limit feedback.
- Platform integration tests for notification permission/service behavior where practical; mock platform channels in ordinary tests.
- Verify foreground app does not receive command-completion notifications.
- Verify app process restart creates new sessions rather than restoring old shells.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update `docs/terminal_tabs.md`, `docs/active_sessions.md`, and notification/background docs as applicable.

## Exit Criteria

- Independent sessions work across tabs and projects within the configured limit.
- No automatic eviction occurs.
- Background limitations and reconnect behavior are truthful and tested.
- Tests/checks pass and docs match implementation.
- User reviews and explicitly accepts Stage 6.