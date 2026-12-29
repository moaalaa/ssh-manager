# Stage 5 — Interactive SSH Terminal Core

- **Status:** Accepted
- **User Accepted:** Yes

## Objective

Deliver the first complete real terminal experience: a direct SSH PTY Login Shell, interactive input/output rendering, and truthful connection and command states.

## Dependencies

- Stage 3 accepted (SSH transport, authentication, and host trust).
- Stage 4 accepted (Project path/type/configuration).
- Terminal renderer and PTY strategy accepted in ADRs.
- No dependency on SFTP or other Phase B work.

## Scope & Deliverables

1. Define a terminal-session contract independent of Flutter widgets and the concrete SSH package.
2. Implement PTY allocation and the server's default Login Shell; do not add custom shell profiles.
3. Implement terminal emulator/rendering with ANSI color handling and resize behavior.
4. Implement command input and stream handling, including multiline input, Enter execution, external keyboard Shift+Enter newline, and mobile keyboard insets.
5. Implement custom terminal toolbar keys Ctrl, Alt, Esc, Tab, and arrows; Ctrl/Alt arm for the next keypress then reset.
6. Implement truthful connection, running, success, failure, timeout, and connection-loss states based on SSH events.
7. On disconnect, end the old shell session; reconnect creates a new shell and never claims to resume a remote process.
8. Implement terminal top bar and output area with persistent command input placement.
9. Keep terminal output in a bounded in-memory buffer only; do not persist output or shell process state.
10. Implement base terminal appearance, LTR direction, and built-in terminal theme definitions from accepted design decisions.

## Out of Scope

- Multiple terminal tabs and global active-session registry (Stage 6).
- Shortcuts, autocomplete, output search, and dangerous-command warnings (Stage 7).
- SFTP, port forwarding, jump hosts, or remote file manager.

## Verification & Tests

- Unit tests for session state transitions, input encoding, Ctrl/Alt behavior, bounded output buffer, and disconnect semantics.
- Renderer/widget tests for ANSI output, scrolling, resize, multiline input, and LTR behavior.
- PTY/SSH adapter tests with deterministic fakes; no live remote connection required.
- Explicit regression test that a disconnected running command is not shown as resumed or successful.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update `docs/terminal_session.md`.

## Exit Criteria

- A user can connect to a Project and use a real interactive Login Shell over PTY.
- Terminal I/O and state are driven by actual SSH events.
- Output is bounded and memory-only; reconnect semantics are honest.
- Tests/checks pass and feature docs match implementation.
- User reviews and explicitly accepts Stage 5.