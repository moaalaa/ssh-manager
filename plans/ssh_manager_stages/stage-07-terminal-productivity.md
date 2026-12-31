# Stage 7 — Terminal Productivity Features

- **Status:** Completed (Pending User Acceptance)
- **User Accepted:** No

## Objective

Complete the daily terminal workflow with safe command composition, shortcuts, autocomplete, output search, clipboard interactions, and risk warnings without changing the real-shell execution model.

## Dependencies

- Stage 5 accepted.
- Stage 6 accepted for per-tab/session context.
- Command history persistence decision SSHM-11 resolved before any history behavior is added.

## Scope & Deliverables

1. Implement global and Project shortcut/group/favorite management.
2. Selecting a shortcut inserts a single command at the current input cursor; it never executes automatically.
3. Implement built-in variables `{project_path}`, `{project_name}`, and `{server_host}`; resolve them against active Project context.
4. Implement custom-variable prompt and insert resolved command for review; never auto-execute.
5. Implement closed-by-default shortcut bottom sheet and favorite access.
6. Implement server/shell-aware command and path autocomplete suggestions that never execute automatically.
7. Implement search within current tab's currently retained output only, with highlighted matches and next/previous navigation.
8. Implement terminal text selection, copy, paste, and multiline paste without auto-execution.
9. Implement configurable dangerous-command warning levels; show Server and Project, require extra confirmation for high-risk patterns, and never silently block commands.
10. Implement haptic feedback at agreed interaction points, respecting app-level preference.
11. Implement command history only to the exact retention/privacy policy accepted under SSHM-11; keep it separate from terminal output and exclude it from project duplication.

## Out of Scope

- Persistent terminal output or shell process snapshots.
- SFTP or file transfer.
- Automatic command execution from shortcut/autocomplete/paste.
- Production mode or risk rules tied to Server Groups.

## Verification & Tests

- Unit tests for shortcut variable resolution, custom variable validation, risk classification, autocomplete mapping, and search result indexing.
- Widget tests for insertion-at-cursor, sheet behavior, favorites, confirmation, selection/copy/paste, and search navigation.
- Tests assert shortcuts, autocomplete, and paste never execute a command.
- Tests assert terminal output remains transient and command history follows the accepted policy.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update feature docs for shortcuts, autocomplete, terminal search, clipboard, and command safety.

## Exit Criteria

- Productivity features compose commands safely and preserve the explicit Enter-to-execute contract.
- Tests/checks pass and docs match implemented behavior.
- User reviews and explicitly accepts Stage 7.