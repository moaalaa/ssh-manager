# ADR-0010: SSH Transport Engine & OpenSSH Config Import Policy

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** **Stage 3** *(do NOT add packages or `INTERNET` permission in Stage 1)*
- **Related Decisions / Docs:** `SSHM-05`, `SSHM-13`, [Product Requirements §6](../../idea/README.md), [ADR-0006](0006-code-organization-and-boundaries.md), [ADR-0011](0011-terminal-renderer-limits-and-command-history.md)

## Context

SSH Manager connects directly from an Android phone to remote SSH servers (no backend or relay). Stage 3 requires:
- Password auth, unencrypted private keys, and passphrase-protected private keys (Ed25519, RSA, ECDSA).
- Explicit first-connection host fingerprint verification and hard blocking on changed fingerprints.
- Truthful connection test before saving server configuration.
- Interactive PTY shell allocation and window resize (Stage 5).
- SFTPv3 readiness for deferred Phase B without coupling Phase A to SFTP types.
- OpenSSH `~/.ssh/config` import for the documented subset.

## Decision

1. **Adopt `dartssh2` (`^4.5.1` range, verified at Stage 3 start)** as the SSH transport engine, wrapped behind pure-Dart domain interfaces (`SshTransport`, `SshSession`) so neither presentation widgets nor Riverpod controllers depend directly on `dartssh2`.
   - **Isolate-offloaded key parsing/decryption:** Bcrypt-encrypted OpenSSH private keys are CPU-intensive; decrypt off the UI isolate (`Isolate.run` / `compute`) to avoid frame drops/ANRs.
   - **Strict host-key verification:** Always wire `onVerifyHostKey` to compare the server's SHA-256 fingerprint against locally stored trusted fingerprints. Never leave `onVerifyHostKey` unset (which silently accepts any host key). Changed fingerprints MUST abort connection and require explicit user review before trusting.
   - **PTY & resize:** Use `client.shell(pty: SSHPtyConfig(term: 'xterm-256color', ...))` with dynamic resize events driven by the terminal renderer (Stage 5).
   - **Phase B readiness (no coupling):** `dartssh2` includes native SFTPv3 support, keeping Phase B unblocked later while Phase A maintains zero SFTP imports, models, or schemas.
2. **OpenSSH `~/.ssh/config` Import Policy (`SSHM-13`):**
   - Parse and allow review/editing of the documented subset only: `Host`, `HostName`, `Port`, `User`, `IdentityFile`.
   - **Do NOT silently ignore or guess unsupported directives.** Explicitly surface warnings in the import review UI for:
     - `ProxyJump` (not supported by product scope)
     - `Include` (not expanded)
     - Wildcard patterns (e.g., `Host *`, `Host *.example.com`) and other unrecognized directives.
   - Offer secure internal import for referenced `IdentityFile` keys when accessible from device storage.

## Alternatives Considered

- **Native C `libssh2` / `libssh` via Dart FFI:** Potentially broader edge-case algorithm/agent coverage, but introduces heavy Android NDK cross-compilation, ABI packaging, security-patch maintenance, and FFI memory-safety risk before proving `dartssh2` has any real gap. Re-evaluate only if real-world testing reveals a concrete `dartssh2` incompatibility.
- **Attempting local `Include` expansion during config import:** Android Scoped Storage restricts arbitrary sibling file reads; partial implicit resolution risks confusing or incomplete imports.

## Consequences & Trade-offs

- **Positive:**
  - Pure Dart — zero NDK build complexity, cross-platform unit testability with fake transports.
  - Supports modern Ed25519/RSA keys, passphrases, `onVerifyHostKey`, PTY, and future SFTPv3 in one well-maintained library.
  - Honest import review UI prevents incomplete or broken SSH configs from being saved silently.
- **Negative / Risks:**
  - Pure-Dart crypto/parsing is slower than C for heavy bcrypt key KDFs (mitigated by offloading to a background isolate).
  - Verify specific older server algorithms/ciphers during Stage 3–9 device/server testing.

## Verification / Implementation Notes

- **Do NOT add `dartssh2` or `INTERNET` permission in Stage 1.**
- All automated unit/adapter tests in Stage 3+ MUST use fake transports/interfaces — never live remote SSH servers.
