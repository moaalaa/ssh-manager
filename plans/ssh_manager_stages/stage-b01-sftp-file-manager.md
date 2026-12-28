# Stage B1 — SFTP File Manager

- **Status:** Reserved (Blocked — Waiting for accepted B0 audit and entry gate)
- **User Accepted:** No

> **MANDATORY ENTRY GATE:** Do not start until Stage B0 is accepted, the SFTP implementation plan and open decisions are approved, Phase A SSH/session foundations remain stable, and the user explicitly authorizes implementation.

## Objective

Deliver the explicitly deferred SFTP File Manager as an isolated feature that reuses accepted SSH authentication and transport capabilities without introducing SFTP dependencies into Phase A.

## Dependencies

- Stage B0 accepted.
- Accepted SFTP-specific architecture, package compatibility, transfer semantics, and data contracts.
- Phase A SSH authentication/session interfaces remain stable.

## Scope & Deliverables

- Browse remote directories and navigate paths.
- Upload and download files with truthful transfer state and cancellation behavior where supported.
- Create folders, delete items, and rename files/folders with explicit destructive confirmations.
- Handle permission failures, missing paths, interrupted transfers, collisions, and overwrite decisions.
- Keep SFTP state and models inside its own feature boundary.
- Add dedicated feature docs and tests.

## Out of Scope

- SSH Jump Hosts, ProxyJump, port forwarding, or tunnels.
- Cloud file sync or remote file management backend.
- Any dependency from Phase A on SFTP-specific contracts.

## Verification & Exit Criteria

- Unit and adapter tests use fake SFTP clients/filesystems.
- Widget tests cover browse, navigation, transfer, cancellation, errors, and destructive confirmation.
- No credentials or sensitive remote content leak into logs.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update the SFTP feature documentation.
- User reviews and explicitly accepts B1.