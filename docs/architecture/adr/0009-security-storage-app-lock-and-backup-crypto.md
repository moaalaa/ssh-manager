# ADR-0009: Secure Storage, App Lock & Backup Cryptography

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** **Stage 2 & Stage 8** *(do NOT add packages, permissions, or `FlutterFragmentActivity` in Stage 1)*
- **Related Decisions / Docs:** `SSHM-04`, `SSHM-08`, `SSHM-12`, [Product Requirements §6–8](../../idea/README.md), [ADR-0004](0004-minimum-android-sdk.md) (`minSdk = 29`)

## Context

SSH Manager stores high-value secrets locally on Android:
- SSH passwords and key passphrases
- Imported SSH private keys
- Mandatory App Lock fallback PIN verifier
- Full password-protected encrypted backups (Stage 8)

All secrets must stay protected by Android Keystore-backed encryption, never enter plain SQLite / `shared_preferences` / JSON exports / logs, and operate cleanly on the approved **`minSdk = 29` (Android 10+)** baseline.

## Decision

### 1. Secure Secret Storage (`SSHM-04` — Stage 2)
- Adopt **`flutter_secure_storage` v10+** using Android Keystore **RSA-OAEP** key wrapping + **AES-GCM** storage encryption (drops deprecated `EncryptedSharedPreferences`).
- Set **`android:allowBackup="false"`** (and exclude encrypted prefs/key files) in `AndroidManifest.xml` starting in Stage 2 so restored stale ciphertext never crashes against a missing Keystore key after reinstall or device migration.
- Store passwords, passphrases, and normal-sized keys in `flutter_secure_storage`. For oversized private keys exceeding key-value size comfort, encrypt the key bytes with **AES-256-GCM** using a Keystore-wrapped data key stored in `flutter_secure_storage`, keeping only ciphertext in app-private storage.
- Expose pure-Dart `SecretStore` / `KeyMaterialStore` interfaces testable with fakes.

### 2. Mandatory App Lock (`SSHM-08` — Stage 2)
- Adopt **`local_auth` v3+** (`MainActivity` migrated from `FlutterActivity` → `FlutterFragmentActivity` and `USE_BIOMETRIC` permission added in Stage 2 — NOT Stage 1).
- Use AndroidX `BiometricPrompt` (Class 3 strong biometrics on Android 10+ per [ADR-0004](0004-minimum-android-sdk.md)) with an **app-managed fallback PIN** (6-digit default, or 4–8 digits).
- Hash/verify the fallback PIN using **Argon2id** (OWASP memory-hard parameters, random salt) stored in secure storage — never store plaintext or fast hashes (SHA-256/MD5).
- **Failed-attempt lockout:** progressive cooldown after 5 consecutive failed attempts (`30s → 1m → 5m`). **No automatic data wipe** on repeated failed attempts.
- Honor the predefined inactivity timeouts from product requirements: Immediately, 30s, 1m, 5m, 15m.

### 3. Encrypted Backup Format (`SSHM-12` — Stage 2 primitives / Stage 8 workflows)
- Adopt **`cryptography` + `cryptography_flutter`** (native acceleration on Android).
- Use a **versioned authenticated-encryption envelope**:
  - Format header / schema version integer
  - Random **16-byte salt**
  - **Argon2id** KDF (OWASP memory-hard baseline: e.g., `memory: 19456` KiB, `iterations: 2`, `parallelism: 4` — tuned/benchmarked on target Android hardware before Stage 8 freeze) deriving a 256-bit key
  - **AES-256-GCM** with random **12-byte nonce** and **128-bit auth tag (`mac`)**
  - Authenticated failure rejects wrong password or tampered/corrupted files immediately without partial restore.
- Readable **JSON export** strictly excludes every secret (passwords, passphrases, private keys, PIN verifier, trusted-key secrets if sensitive).

## Alternatives Considered

- **`flutter_secure_storage` only (no wrapped file fallback):** Simpler, works for standard OpenSSH keys, but less comfortable for unusually large PEM/key blobs or bulk key material.
- **OS device credential fallback instead of app PIN:** Avoids managing a PIN verifier, but couples app unlock to device screen-lock changes and behaves inconsistently across API 29–30 OEMs.
- **Auto-wipe after failed PIN attempts:** Higher anti-brute-force protection, but risks catastrophic accidental loss of SSH configs/keys for legitimate users.
- **PBKDF2 / AES-CBC:** Wider legacy library support, but weaker resistance against GPU/ASIC cracking than Argon2id and lacks built-in AEAD authentication compared to AES-256-GCM.

## Consequences & Trade-offs

- **Positive:**
  - Modern Keystore cryptography (`RSA-OAEP` + `AES-GCM`), zero deprecated Jetpack Security dependency.
  - Progressive cooldown prevents brute-force PIN guessing without risking irreversible accidental lockout wipes.
  - Authenticated backup envelope detects tampering and wrong passwords cleanly.
- **Negative / Risks:**
  - Argon2id memory-hard tuning must be benchmarked on a constrained Android device to avoid ANRs (run inside an isolate or native accelerator via `cryptography_flutter`).
  - Handle `KeyPermanentlyInvalidatedException` / decryption failures gracefully without crashing or silently wiping without user awareness.

## Verification / Implementation Notes

- **Do NOT modify `MainActivity.kt` or `AndroidManifest.xml`, and do NOT add crypto/auth packages in Stage 1.**
- Test with fake secret stores, fake biometrics, deterministic clocks, and fixed Argon2id/AES-GCM test vectors in Stages 2 & 8 (wrong password, tampered ciphertext/tag, unsupported version, cooldown progression).
