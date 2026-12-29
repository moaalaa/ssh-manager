# Stage 3 — Server Management & SSH Trust

- **Status:** Accepted
- **User Accepted:** Yes

## Objective

Deliver a complete server-management workflow with secure authentication, direct SSH connectivity, host fingerprint verification, and a truthful connection test before saving server configuration.

## Dependencies

- Stage 2 accepted.
- Accepted SSH engine supports required authentication methods, host-key callbacks, and Android runtime.
- SSH key/secret interfaces from Stage 2 are available.

## Scope & Deliverables

1. Implement Server, ServerGroup, and ServerTag domain/data contracts and migrations.
2. Implement server list, add/edit, details, delete, group management, tag management, and validation.
3. Implement password and private-key authentication, including optional passphrase prompting/saving through secure storage.
4. Implement shared SSH Key Library: import secure copy, list metadata, replace, inspect project usage, and safe delete confirmation.
5. Implement SSH transport adapter and connection test without persisting unsaved form values.
6. Implement first-connection host fingerprint review and local trust persistence; changed fingerprints must block connection pending explicit review.
7. Surface connection state and actionable errors without leaking credentials.
8. Implement supported SSH config import subset (Host, HostName, Port, User, IdentityFile), multi-entry review/edit, available key import, and explicit unsupported ProxyJump reporting.
9. Implement server list project count and connection status through explicit feature contracts; project count may be zero until Stage 4.

## Out of Scope

- Project CRUD and project templates.
- Interactive PTY terminal and terminal tabs.
- SSH Jump Hosts, ProxyJump connectivity, port forwarding/tunnels.
- SFTP or Phase B interfaces.

## Verification & Tests

- Unit tests for validation, SSH config parsing, host fingerprint decisions, and server/group/tag rules.
- Adapter tests with fake SSH server/client interfaces; no live SSH server in automated tests.
- Widget tests for add/edit/test/save, trust prompts, changed fingerprint blocking, key usage warning, and import review.
- Secret leakage tests for storage, logs, diagnostics, and error messages.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update `docs/servers.md`, `docs/ssh_connection.md`, and `docs/ssh_keys.md` as applicable.

## Exit Criteria

- User can add, test, trust, save, edit, group, tag, and delete servers safely.
- Authentication secrets remain in secure storage only.
- Host-key changes cannot be silently accepted.
- All tests/checks pass and feature docs describe actual behavior.
- User reviews and explicitly accepts Stage 3.