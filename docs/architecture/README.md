# Application Architecture

**Status:** Proposed architecture boundaries. Not yet an implementation decision or package selection.

## Goals

- Keep presentation, application behavior, domain rules, and infrastructure responsibilities explicit.
- Make SSH lifecycle and terminal I/O independently understandable and testable.
- Keep local persistence and secret storage behind clear interfaces.
- Avoid hidden global state and unnecessary abstraction.
- Keep the app local-first; no application backend or cloud synchronization is required.

See [Code Structure](code-structure.md) for the proposed feature-first layout and responsibility boundaries.

## Decisions still requiring review

Do not assume a state-management library, router, dependency-injection framework, database, SSH package, or terminal-rendering package has been selected. Evaluate and record those choices separately with short Architecture Decision Records (ADRs).

## Non-negotiable product boundaries

- The Flutter app connects directly to SSH servers; there is no application backend or laptop relay.
- Credentials and private keys use secure local storage; secrets must not be logged or stored in plaintext.
- Terminal output is in-memory only and is never persisted.
- Reopening a project creates new shell sessions; it does not restore old shell processes.
- A lost SSH connection does not imply that a remote command or process can be resumed.
- Product configuration is local; there is no account or cloud sync.
- UI must not claim an SSH action succeeded until the SSH layer confirms it.

## Architecture review order

1. Confirm feature boundaries and dependency direction.
2. Decide state management and navigation.
3. Decide local persistence and secure storage.
4. Decide SSH transport, PTY, and terminal rendering technology.
5. Define session lifecycle and background execution boundaries.
6. Define error mapping, diagnostics, and logging redaction.
7. Define testing strategy and package constraints.