# Stage 2 — Local Data & Security Foundation

- **Status:** Accepted
- **User Accepted:** Yes

## Objective

Implement the local-first persistence and security foundations that all credential-bearing and configuration features can safely reuse, including versioned migrations, secure secret storage, and mandatory App Lock.

## Dependencies

- Stage 1 accepted.
- Database, secure-storage, biometric/PIN, and cryptographic choices recorded in ADRs.

## Scope & Deliverables

1. Implement the selected local database/storage layer with explicit repositories and versioned, backwards-compatible migrations.
2. Define immutable domain models, validation, explicit stable enum string values, and serialization boundaries.
3. Implement secure storage for passwords, private keys, and passphrases; persist only references/metadata in ordinary local storage.
4. Define key import/copy ownership and secure deletion/replacement behavior for app-private key material.
5. Implement mandatory App Lock: biometric authentication with PIN fallback, PIN setup/verification, inactivity timeout choices, lock/unlock lifecycle, and sensitive-value reveal policy.
6. Add secure logging/redaction primitives and ensure secrets cannot enter diagnostics.
7. Define encrypted backup cryptographic primitives and versioned envelope only if the chosen design is fully reviewed; full backup/restore UI and data coverage remain Stage 8.
8. Provide fakes for database, secure storage, biometrics, clock, and platform interfaces.

## Out of Scope

- Server and Project CRUD.
- SSH network connection, host trust, PTY, or terminal.
- SFTP-specific persistence or services.
- Full backup/restore and JSON import/export workflows.

## Verification & Tests

- Serialization round-trips and invalid/unknown enum values.
- Migration tests from the initial schema and representative older versions.
- Secure storage tests with fakes; assert secrets never appear in ordinary storage, JSON, or logs.
- App Lock widget/unit tests for setup, success/failure, PIN fallback, timeout, and lifecycle.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update feature docs for local persistence, secure storage, and App Lock.

## Exit Criteria

- Local data upgrades are versioned and backward-compatible.
- Secret handling has explicit interfaces and passing leakage tests.
- App Lock is mandatory and works with the accepted fallback policy.
- Tests, formatting, and analysis pass; feature docs are current.
- User reviews and explicitly accepts Stage 2.