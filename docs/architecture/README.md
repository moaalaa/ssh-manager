# Application Architecture

**Status:** Proposed architecture boundaries. Not yet an implementation decision or package selection.

## Goals

- Keep presentation, application behavior, domain rules, and infrastructure responsibilities explicit.
- Make SSH lifecycle and terminal I/O independently understandable and testable.
- Keep local persistence and secret storage behind clear interfaces.
- Avoid hidden global state and unnecessary abstraction.
- Keep the app local-first; no application backend or cloud synchronization is required.

See [Code Structure](code-structure.md) for the proposed feature-first layout and responsibility boundaries.

## Recorded ADRs

See the [ADR Index](adr/README.md) — all 12 core architecture decisions (`ADR-0001`–`ADR-0012`) are now **Approved**:
- **Stage 1 Foundation (`ADR-0001`–`ADR-0007`):** Riverpod without codegen ([ADR-0001](adr/0001-state-management-riverpod.md)), `go_router` 3-tab shell & terminal tab boundary ([ADR-0002](adr/0002-navigation-go-router.md)), Flutter `gen-l10n` + ARB + `LtrBoundary` ([ADR-0003](adr/0003-localization-and-directionality.md)), Android `minSdk = 29` & `com.mix_code.ssh_manager` ([ADR-0004](adr/0004-minimum-android-sdk.md)), retain `material_ui` + owned Zinc/Slate + Blue tokens & hybrid tactile motion ([ADR-0005](adr/0005-ui-architecture-and-design-system.md)), feature-first code organization & boundaries ([ADR-0006](adr/0006-code-organization-and-boundaries.md)), and `shared_preferences` UI prefs + fake-first testing foundation ([ADR-0007](adr/0007-preferences-boundary-and-testing-foundation.md)).
- **Stage 2–8 Architecture (`ADR-0008`–`ADR-0012`, installed only in their owning stages):** Drift DB ([ADR-0008](adr/0008-local-database-drift.md)), `flutter_secure_storage` + `local_auth`/Argon2id PIN + Argon2id/AES-256-GCM backup ([ADR-0009](adr/0009-security-storage-app-lock-and-backup-crypto.md)), `dartssh2` + SSH config import policy ([ADR-0010](adr/0010-ssh-engine-and-config-import.md)), `xterm3` + limits + command history ([ADR-0011](adr/0011-terminal-renderer-limits-and-command-history.md)), and `specialUse` FGS + notifications + haptics + screen spec order ([ADR-0012](adr/0012-background-sessions-notifications-haptics-and-screen-specs.md)).

## Remaining Follow-Ups

- Stage 6 spike inside [ADR-0012](adr/0012-background-sessions-notifications-haptics-and-screen-specs.md): `flutter_foreground_task` vs thin native Kotlin `specialUse` Foreground Service.
- Stage 9 profiling: validate/tune initial testing defaults (`5` active sessions, `5,000` scrollback lines/tab).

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