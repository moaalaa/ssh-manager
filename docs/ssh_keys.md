# SSH Key Library

- **Version added:** v0.1.0
- **Status:** active

## Summary

Provides the shared local SSH Key Library (`Product Requirements §6.2–6.3`): imports secure internal copies of private keys from device storage without modifying source files, supports optional passphrase saving with opt-out, replaces key material while keeping references intact, inspects referencing Servers (and Projects in Stage 4), and deletes keys safely after confirmation.

## Input

- **User actions:** Pick device key file (`DeviceFilePicker` / `file_picker` `13.6.3`), enter key name, optional passphrase, and `savePassphrase` checkbox (default `true`).
- **Persistence reads:** `SshKeyMetadataEntries`, `KeyMaterialStore` (inline `SecretStore` or AES-256-GCM wrapped `.enc` file), and `SshKeyUsageLookup` (`DriftServerRepository`).

## Output

- **Screen:** `SshKeyLibraryScreen` on `/keys`.
- **Storage writes:** Encrypted private key bytes + optional saved passphrase via `KeyMaterialStore`; non-secret metadata via `DriftSshKeyMetadataRepository`.
- **State emitted:** `AsyncNotifier<List<SshKeyMetadata>>` (`sshKeysControllerProvider`).

## Flow

1. User taps **Import Key** or **Replace** on `SshKeyLibraryScreen`.
2. `FilePickerDeviceFilePicker` calls `FilePicker.pickFile(...)` and reads bytes in memory without mutating the source file.
3. `SshKeyLibraryService.inspectKeyBytes` inspects key format, encryption state, and SHA-256 fingerprint off the UI isolate via `SshTransport`.
4. Metadata dialog collects key name, optional passphrase, and save-passphrase preference (checked by default; user may opt out).
5. On **Delete**, `SshKeyUsageLookup.findUsages(keyId)` lists every referencing Server (and Project once Stage 4 ships) inside the confirmation dialog before wiping `KeyMaterialStore` and metadata.

## Files

- `lib/features/ssh_keys/domain/ssh_key_usage.dart` - `SshKeyUsageKind`, `SshKeyUsageReference`, and `SshKeyUsageLookup`.
- `lib/features/ssh_keys/domain/device_file_picker.dart` - Pure-Dart `PickedFileData` and `DeviceFilePicker`.
- `lib/features/ssh_keys/domain/ssh_key_library_service.dart` - Import, inspect, replace, usage lookup, load-for-connection, and safe delete coordinator.
- `lib/features/ssh_keys/data/file_picker_device_file_picker.dart` - `file_picker` `13.6.3` adapter.
- `lib/features/ssh_keys/presentation/ssh_keys_providers.dart` - Riverpod DI providers (including SSH transport/trust providers) and `SshKeysController`.
- `lib/features/ssh_keys/presentation/ssh_key_library_screen.dart` - Shared SSH Key Library screen and metadata/delete dialogs.

## What it touches

- `pubspec.yaml` (`file_picker: ^13.6.3`).
- `KeyMaterialStore` / `SecretStore` and `SshKeyMetadataRepository` (from Stage 2).
- `DriftServerRepository` (`SshKeyUsageLookup`).
- Route: `/keys` (linked from Servers List, Server Form, and Settings).

## Tests

- `test/features/ssh_keys/domain/ssh_key_library_service_test.dart` - Encrypted key import (save vs opt-out), replace preserving ID, usage lookup, and safe deletion.
- `test/features/ssh_keys/presentation/ssh_key_library_screen_test.dart` - Widget test for importing encrypted key with passphrase opt-out and delete confirmation displaying referencing Server names.

## Notes

- Original private key files on device storage are never modified or deleted.
- When a key is deleted, referencing Servers remain intact with `sshKeyId` set to `null` via SQLite `ON DELETE SET NULL`.
- **Changed in v0.1.0:** Stage 4 switched `sshKeyUsageLookupProvider` to `CompositeSshKeyUsageLookup` combining `DriftServerRepository` and `DriftProjectRepository`, so delete confirmations now display both referencing Servers and referencing Projects.
