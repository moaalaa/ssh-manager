# Stage 8 — App-Wide Features & Data Transfer

- **Status:** Pending
- **User Accepted:** No

## Objective

Complete the supporting application workflows around the core server/project/terminal experience: onboarding, global search, settings, diagnostics, and safe backup/import/export.

## Dependencies

- Stages 1–7 accepted.
- Backup cryptographic format and command-history policy resolved.
- All data owners expose stable export/import contracts.

## Scope & Deliverables

1. Implement skippable first-launch onboarding for server setup, project creation, SSH auth, terminal, and shortcuts; allow replay from Settings.
2. Implement global search across Servers, Projects, and Shortcuts, navigating to the relevant context.
3. Implement app settings: app theme, app language, haptics, App Lock timeout, active-session maximum, diagnostics access, and onboarding replay.
4. Implement per-Project notification preferences and terminal preferences where not already delivered by owning stages.
5. Implement Diagnostics screen for sanitized SSH/connection/auth errors, app version, SSH engine version, and clear logs.
6. Implement encrypted full backup/restore including configuration, keys, passwords, passphrases, and required auth secrets; require user-chosen backup password.
7. Implement readable JSON configuration import/export excluding every secret.
8. Validate backup compatibility/versioning, wrong password, corrupted file, partial import, duplicate identifiers, and restore conflict policy.
9. Ensure sensitive screens prevent screenshots/screen recording only where required; do not apply globally.
10. Complete settings and feedback states for loading, empty, error, success, and destructive operations.

## Out of Scope

- Cloud sync, accounts, backend, or laptop relay.
- Home screen widgets.
- Custom terminal theme editor.
- SFTP, jump hosts, port forwarding/tunnels.
- Features already owned by earlier stages should not be reimplemented.

## Verification & Tests

- Unit tests for global search indexing, diagnostics redaction, backup encryption/decryption, schema/version validation, JSON secret exclusion, and import conflict handling.
- Widget tests for onboarding, settings, search, diagnostics, and transfer flows.
- Security tests verify backup secrets are encrypted and readable JSON/logs contain no secret values.
- Test corrupted backup, wrong password, unsupported backup version, and interrupted/invalid import.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update docs for onboarding, global search, settings, diagnostics, backup/restore, and JSON import/export.

## Exit Criteria

- All app-wide workflows are complete and consistent with local-only product boundaries.
- Secrets are included only in authenticated encrypted backups and excluded from readable JSON/logs.
- Tests/checks pass and docs match implementation.
- User reviews and explicitly accepts Stage 8.