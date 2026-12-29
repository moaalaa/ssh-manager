# Secure Storage, Key Material & Crypto Primitives

- **Version added:** v0.1.0
- **Status:** active

## Summary

Implements SSH Manager's Android Keystore-backed secret storage (`flutter_secure_storage` v10+ RSA-OAEP + AES-GCM), hybrid inline/AES-256-GCM wrapped-file SSH private key storage, Argon2id PIN hashing, versioned Argon2id + AES-256-GCM backup crypto envelopes, secret redaction, temporary secret reveal policy, and screen-scoped `FLAG_SECURE` protection (`ADR-0009`).

## Input

- **Secrets:** App Lock Argon2id PIN verifier JSON, SSH private key bytes, optional saved key passphrases.
- **Backup payloads (Stage 8 consumers):** raw plaintext bytes and user-chosen backup password; `EncryptedBackupEnvelope` JSON maps for decryption.
- **Platform config:** `android:allowBackup="false"`, `android:fullBackupContent="false"`, `MainActivity` `MethodChannel('com.mix_code.ssh_manager/screen_security')`.
- **Reveal controls:** user tap to temporarily reveal an obscured field (`SecretRevealPolicy.defaultRevealDuration = 15s`).

## Output

- **Encrypted storage writes:**
  - `SecretStore` (`SecureStorageSecretStore`) using Android Keystore `RSA_ECB_OAEPwithSHA_256andMGF1Padding` + `AES_GCM_NoPadding` (`migrateOnAlgorithmChange: true`).
  - `KeyMaterialStore`: keys `<= 8192` bytes stored base64-encoded in `SecretStore` (`KeyStorageMode.secureStore`); keys `> 8192` bytes encrypted with a random 256-bit AES-256-GCM DEK (DEK in `SecretStore`, authenticated ciphertext JSON in app-private `encrypted_keys/<keyId>.enc`, `KeyStorageMode.wrappedFile`).
- **Deletion cleanup:** `deleteKeyMaterial(keyId)` deletes `SecretStore` entries, overwrites any `.enc` file bytes with zeros before unlinking, and deletes any saved passphrase.
- **Backup envelopes:** `EncryptedBackupEnvelope` (`formatVersion: 1`, `kdf: 'argon2id'`, `cipher: 'aes-256-gcm'`, random 16B salt, random 12B nonce, 128-bit auth tag).
- **Screen protection:** Android `FLAG_SECURE` added only while `SensitiveScreenGuard` is mounted (reference-counted via `ScreenSecurityCoordinator`).

## Flow

1. Caller passes key bytes or secrets to `KeyMaterialStore` / `SecretStore` (or `PinHasher` / `BackupCryptoService`).
2. `KeyMaterialStore` validates `keyId` (`^[a-zA-Z0-9_-]{1,64}$`), clears any prior representation, stores inline or encrypts into an app-private `.enc` file using a fresh AES-256-GCM DEK, and returns `KeyStorageMode`.
3. `SecureStorageSecretStore` wraps `PlatformException`s into `SecretStoreException` without leaking secret values.
4. `SensitiveScreenGuard` calls `ScreenSecurityCoordinator.acquire()` on mount and `release()` on dispose, invoking `setSecureScreen` over the native `MethodChannel`.

## Files

- `lib/core/security/secret_store.dart` - Pure-Dart `SecretStore` interface and `SecretStoreException`.
- `lib/core/security/secure_storage_secret_store.dart` - `flutter_secure_storage` v10+ Android Keystore adapter.
- `lib/core/security/argon2_config.dart` - Immutable `Argon2Config` with `owaspDefault` (`memoryKib: 19456`, `iterations: 2`, `parallelism: 2`, `hashLength: 32`).
- `lib/core/security/pin_hasher.dart` - `PinHashRecord`, `PinHasher` (Argon2id + random 16B salt + constant-time byte compare).
- `lib/core/security/backup_crypto_envelope.dart` - `EncryptedBackupEnvelope`, `BackupCryptoService`, `BackupCryptoException`, and `BackupCryptoErrorCode`.
- `lib/core/security/key_material_store.dart` - `KeyStorageMode`, `AppPrivateDirectoryProvider`, `PathProviderKeysDirectory`, and `KeyMaterialStore`.
- `lib/core/security/screen_security_service.dart` - `ScreenSecurityService`, `MethodChannelScreenSecurityService`, and reference-counted `ScreenSecurityCoordinator`.
- `lib/core/security/secret_reveal_policy.dart` - `SecretRevealPolicy` and clock-driven `SecretRevealController`.
- `android/app/src/main/AndroidManifest.xml` - Disables Android Auto-Backup (`allowBackup="false"`, `fullBackupContent="false"`).
- `android/app/src/main/kotlin/com/mix_code/ssh_manager/MainActivity.kt` - Registers `com.mix_code.ssh_manager/screen_security` `FLAG_SECURE` channel handler.

## What it touches

- `pubspec.yaml` / `pubspec.lock` (`flutter_secure_storage`, `cryptography`, `cryptography_flutter`, `path_provider`, `path`).
- Android Keystore, app-private support directory (`encrypted_keys/`), and Android window `FLAG_SECURE`.
- Does **not** expose any network permissions, SSH client, or Stage 8 backup/restore UI.

## Tests

- `test/core/security/pin_hasher_test.dart` - OWASP defaults, random salt uniqueness, verify pass/fail, JSON round-trip, constant-time equality.
- `test/core/security/backup_crypto_envelope_test.dart` - Round-trip encryption/decryption, wrong password, tampered ciphertext/MAC, unsupported version, malformed JSON.
- `test/core/security/key_material_store_test.dart` - Inline storage, oversized AES-256-GCM wrapped file with zero plaintext leak, replace cleanup, delete cleanup, invalid `keyId` rejection.
- `test/core/security/secret_reveal_policy_test.dart` - Default hidden state, temporary reveal, deterministic auto-hide via `FakeClock`.

## Notes

- **Original key files untouched:** `KeyMaterialStore` accepts copied bytes; importing from device storage (Stage 3) must read without mutating the source file.
- **No global `FLAG_SECURE`:** Screenshots remain enabled on ordinary screens (`Servers`, `Sessions`, `Settings`) and are blocked strictly when `SensitiveScreenGuard` is mounted.
- **Plugin auto-registration:** `FlutterCryptography.enable()` is deprecated in `cryptography_flutter` `2.3.4` and is intentionally omitted because Flutter enables the plugin automatically.
- **Upstream KGP warning:** Gradle noted that `cryptography_flutter` `2.3.4` still applies the legacy Kotlin Gradle Plugin; monitor plugin updates before future Flutter releases enforcing Built-in Kotlin.
