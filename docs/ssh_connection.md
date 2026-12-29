# SSH Connection & Host Trust

- **Version added:** v0.1.0
- **Status:** active

## Summary

Wraps `dartssh2` behind a pure-Dart `SshTransport` interface (`ADR-0010`), implements explicit first-connection host fingerprint verification and changed-fingerprint blocking, offloads private-key decryption to a background isolate, scrubs secrets from errors and diagnostics, and parses the supported OpenSSH `~/.ssh/config` subset.

## Input

- **Connection test request (`SshConnectionRequest`):** `host`, `port`, `username`, `authMethod`, transient `password` or `privateKeyBytes` + optional `passphrase`, and `timeout`.
- **Host key verification callback:** negotiated/canonical host key algorithm and OpenSSH `SHA256:<base64>` fingerprint.
- **OpenSSH config text:** raw UTF-8 text from user-selected `~/.ssh/config`.
- **Persistence reads:** `TrustedHostFingerprints` table via `TrustedHostRepository`.

## Output

- **Result (`SshTestResult`):** truthful success or typed `SshTestFailureKind` (`hostUntrusted`, `hostFingerprintChanged`, `authenticationFailed`, `passphraseRequired`, `invalidPrivateKey`, `connectionRefused`, `hostUnreachable`, `timeout`, `protocolError`, `unknown`) with redacted detail.
- **Key inspection (`SshKeyInspection`):** validity, `SshKeyType`, encrypted/passphrase status, and SHA-256 fingerprint.
- **Host trust writes:** explicit user-confirmed `HostFingerprint` entries persisted in `trusted_host_fingerprints`.
- **Diagnostics:** redacted events written to `DiagnosticRepository`.
- **Config parse output (`SshConfigParseResult`):** parsed `SshConfigEntry` list plus explicit global/per-entry warnings.

## Flow

1. `SshConnectionService.testConnection` registers transient request secrets with a composite `SecretRedactor`.
2. `DartSshTransport` opens a TCP `SSHSocket`, parses any private key in `Isolate.run(...)`, and initializes `SSHClient` with `onVerifyHostKeyBlob` always wired.
3. During handshake, `HostTrustVerifier.evaluate` checks `(host, port)` against `DriftTrustedHostRepository`:
   - Matching fingerprint → returns `true` and continues authentication.
   - Unknown host → returns `false`, aborts before auth, returns `hostUntrusted` + `HostTrustDecision`.
   - Changed fingerprint → returns `false`, aborts before auth, returns `hostFingerprintChanged` + `HostTrustDecision` containing both old and new fingerprints.
4. `showHostTrustDialog` presents the decision natively (`barrierDismissible: false`); only explicit confirmation calls `trustAndRetest`.

## Files

- `lib/core/id/id_generator.dart` - `IdGenerator` interface and `RandomIdGenerator` (RFC 4122 v4 UUIDs).
- `lib/features/ssh/domain/auth_method.dart` - `AuthMethod` enhanced enum (`password`, `private_key`).
- `lib/features/ssh/domain/connection_status.dart` - `ConnectionStatus` enhanced enum.
- `lib/features/ssh/domain/host_fingerprint.dart` - `HostTrustStatus`, `HostFingerprint`, `HostTrustDecision`, and `normalizeHostKey`.
- `lib/features/ssh/domain/trusted_host_repository.dart` - Pure-Dart trust repository interface.
- `lib/features/ssh/domain/host_trust_verifier.dart` - Host key evaluation and explicit trust persistence.
- `lib/features/ssh/domain/ssh_transport.dart` - `SshConnectionRequest`, `SshTestFailureKind`, `SshTestResult`, `SshKeyInspection`, and `SshTransport`.
- `lib/features/ssh/domain/ssh_connection_service.dart` - Trust gating, redacted diagnostics, and `trustAndRetest`.
- `lib/features/ssh/domain/ssh_config_parser.dart` - OpenSSH config subset parser (`Host`, `HostName`, `Port`, `User`, `IdentityFile`) with explicit unsupported warnings.
- `lib/features/ssh/data/drift_trusted_host_repository.dart` - Drift implementation for `trusted_host_fingerprints`.
- `lib/features/ssh/data/dartssh2_transport.dart` - `dartssh2` `4.5.1` adapter with isolate-offloaded key parsing.
- `lib/features/ssh/presentation/host_trust_dialog.dart` - Native `AlertDialog` for first-connection trust and changed-fingerprint blocking.

## What it touches

- `pubspec.yaml` (`dartssh2: ^4.5.1`).
- `android/app/src/main/AndroidManifest.xml` (`android.permission.INTERNET` only — no FGS or notification permissions).
- Drift schema v2 table: `trusted_host_fingerprints`.
- `DiagnosticRepository` / `SecretRedactor`.

## Tests

- `test/features/ssh/domain/host_trust_verifier_test.dart` - Enum/JSON round-trips, first connection, trust, match, changed-fingerprint blocking, replace, and revoke.
- `test/features/ssh/domain/ssh_config_parser_test.dart` - Subset parsing, multi-alias hosts, quotes, `=`, `ProxyJump`, `Include`, wildcards, invalid port, and unknown directive warnings.
- `test/features/ssh/domain/ssh_connection_service_test.dart` - Fake transport tests covering abort-before-auth, `trustAndRetest`, changed-fingerprint hard block, and strict secret redaction in `toString()`, errors, and diagnostics.

## Notes

- `dartssh2` `4.5.1` uses `SSHKeyPair.isEncryptedPem(pem)` and `onVerifyHostKeyBlob(negotiatedType, fingerprintBytes, hostKeyBlob)`; `fingerprintBytes` is UTF-8 encoded `SHA256:<base64>`.
- `onVerifyHostKey` / `onVerifyHostKeyBlob` is never left null and `disableHostkeyVerification` is never set to `true`.
- Interactive PTY shell sessions belong to Stage 5; Jump Hosts / `ProxyJump` and port forwarding are explicitly out of scope.
