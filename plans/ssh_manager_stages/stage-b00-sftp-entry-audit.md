# Stage B0 — SFTP Entry Audit

- **Status:** Reserved (Blocked — Waiting for Phase A SSH/session foundation and explicit authorization)
- **User Accepted:** No

> **MANDATORY ENTRY GATE:** This audit may begin only after Phase A SSH transport, authentication, host verification, and session lifecycle are implemented and accepted, and the user explicitly authorizes planning the deferred SFTP File Manager. No Phase A stage may import, reference, or depend on SFTP-specific models, storage schemas, services, widgets, or enums.

## Objective

Perform a read-only audit of the accepted SSH/session architecture and determine whether it can safely support SFTP without coupling the Phase A terminal implementation to file-transfer concerns.

## Dependencies

- Phase A Stages 3, 5, and 6 accepted.
- Explicit user authorization to open the deferred SFTP track.

## Scope & Deliverables

- Inspect the selected SSH engine's actual SFTP capabilities and platform compatibility.
- Define SFTP connection ownership and whether it shares or separately acquires transport/session resources.
- Map product requirements for browse, upload, download, create folder, delete, and rename.
- Identify transfer cancellation, progress reporting, overwrite/conflict behavior, path safety, and permission errors.
- Define SFTP-specific models, service contracts, transfer state, UI screens, tests, and documentation gaps.
- Produce a dedicated SFTP stage plan and open-decision table before implementation.

## Out of Scope

- Any SFTP code, package, schema, or UI before this audit is accepted.
- Any change to Phase A SSH or terminal behavior unless a separately accepted change is required.

## Verification & Exit Criteria

- Read-only audit completed against the actual accepted Phase A code.
- All SFTP dependencies and security boundaries are explicit.
- User accepts B0 and the resulting implementation scope before B1 starts.