# Server Management

- **Version added:** v0.1.0
- **Status:** active

## Summary

Delivers local-first SSH Server, Server Group, and Server Tag CRUD, search/filtering, truthful draft Test Connection without persisting unsaved form values, and OpenSSH `~/.ssh/config` import review (`docs/design/screens/servers.md`).

## Input

- **User/form inputs:** Server name, host/IP, port (`1–65535`), username, `AuthMethod` (`password` or `private_key`), transient SSH password or shared Key Library reference, optional group ID, tag IDs, search query, group/tag filter chips, and OpenSSH `~/.ssh/config` file bytes.
- **Persistence reads:** `ServerGroups`, `Servers`, `ServerTags`, `ServerTagLinks` in Drift schema v2; `ServerCredentialStore` (`SecretStore` key `server_password_<serverId>`); `SshKeyMetadataRepository`.
- **Feature contracts:** `ServerProjectCountProvider` (Stage 3 default `ZeroServerProjectCountProvider` returning `0`), `ServerConnectionStatusProvider` (Stage 3 default `DisconnectedServerConnectionStatusProvider` returning `ConnectionStatus.disconnected`).

## Output

- **Screens:** `ServersListScreen` (inside `ServersShellView` on `/servers`), `ServerFormScreen` (`/servers/new`, `/servers/:serverId/edit`), `ServerDetailsScreen` (`/servers/:serverId`), `SshConfigImportScreen` (`/servers/import-config`), and groups/tags modal sheet.
- **Local writes:** Atomic Drift transactions for `servers` + `server_tag_links`; `server_groups` and `server_tags`; passwords strictly in `SecretStore` (deleted automatically on server deletion or auth switch from `password` to `private_key`).
- **State emitted:** `AsyncNotifier<ServersListState>` (`serversControllerProvider`).

## Flow

1. Screen (`ServersListScreen` / `ServerFormScreen` / `ServerDetailsScreen` / `SshConfigImportScreen`) invokes `ServersController` or `SshConfigImportService`.
2. `ServerManagementService` validates drafts via `ServerValidator`.
3. For **Test Connection**, builds a transient `SshConnectionRequest` and delegates to `SshConnectionService` without writing to `ServerRepository` or `ServerCredentialStore`.
4. For **Save**, writes password (if provided) to `ServerCredentialStore` (`SecretStore`) or deletes it when switching to `private_key`, then persists non-secret metadata in `DriftServerRepository`.
5. For **Config Import**, `SshConfigImportService` parses `~/.ssh/config` via `SshConfigParser`, leaves `ProxyJump` entries unselected with prominent warnings, lets users edit entries and optionally import referenced key files, and saves selected valid entries.

## Files

- `lib/features/servers/domain/server.dart` - Immutable non-secret `Server` model.
- `lib/features/servers/domain/server_group.dart` - Immutable `ServerGroup` model.
- `lib/features/servers/domain/server_tag.dart` - Immutable `ServerTag` model.
- `lib/features/servers/domain/server_summary.dart` - Read model combining Server, group, tags, key name, project count, and connection status.
- `lib/features/servers/domain/server_contracts.dart` - `ServerProjectCountProvider` and `ServerConnectionStatusProvider` contracts with Stage 3 defaults.
- `lib/features/servers/domain/server_validator.dart` - `ServerDraft`, `ServerValidationErrorCode`, and `ServerValidator`.
- `lib/features/servers/domain/server_repository.dart` - Pure-Dart `ServerRepository` contract.
- `lib/features/servers/domain/server_credential_store.dart` - `SecretStore` wrapper for server SSH passwords.
- `lib/features/servers/domain/server_management_service.dart` - CRUD, filtering, credential lifecycle, and non-persisting Test Connection coordinator.
- `lib/features/servers/domain/ssh_config_import_service.dart` - Editable import review session and selective save coordinator.
- `lib/features/servers/data/drift_server_repository.dart` - Drift implementation of `ServerRepository` and `SshKeyUsageLookup`.
- `lib/features/servers/presentation/servers_providers.dart` - Riverpod dependency providers and `ServersController`.
- `lib/features/servers/presentation/servers_list_screen.dart` - Servers list, search, group/tag filters, and management modal sheet.
- `lib/features/servers/presentation/server_form_screen.dart` - Add/Edit form with `SecretRevealController` + `SensitiveScreenGuard` and truthful Test Connection.
- `lib/features/servers/presentation/server_details_screen.dart` - Server details, trusted host key display/revoke, Edit/Delete, and Stage 4 Projects placeholder.
- `lib/features/servers/presentation/ssh_config_import_screen.dart` - OpenSSH config import review UI with `ProxyJump` warnings.
- `lib/app/shell/servers_shell_view.dart` - Shell tab wrapper rendering `ServersListScreen`.
- `lib/shared/design_system/components/app_status_badge.dart` - Reusable token-driven status badge.

## What it touches

- Drift schema v2 tables: `server_groups`, `servers`, `server_tags`, `server_tag_links`.
- `SecretStore` keys: `server_password_<serverId>`.
- Routes: `/servers`, `/servers/new`, `/servers/import-config`, `/servers/:serverId`, `/servers/:serverId/edit`.
- Shared docs: `docs/design/screens/servers.md`, `lib/l10n/app_{en,ar}.arb`.
- Does **not** include Project CRUD/templates (Stage 4), interactive PTY terminal (Stage 5), Jump Hosts / `ProxyJump` connectivity, or Phase B / SFTP.

## Tests

- `test/features/servers/domain/server_management_service_test.dart` - Validation, redacted `toString()`, non-persisting draft Test Connection, CRUD, groups/tags, filtering, and password cleanup on auth switch/delete.
- `test/features/servers/presentation/servers_flow_test.dart` - Add → Test Connection → first-connection trust dialog → Save → list display, `ProxyJump` warning on SSH config import, and Arabic RTL `LtrBoundary` endpoint rendering.
- `test/core/storage/app_database_migration_v2_test.dart` - SQLite v1→v2 migration preserving v1 rows and verifying FK `SET NULL` / `CASCADE`.

## Notes

- Editing a Server's connection details propagates automatically to referencing features once Stage 4 Projects link to `servers.id`.
- `projectCount` truthfully reads `0` and `connectionStatus` truthfully reads `disconnected` until Stage 4 and Stages 5–6 plug in real providers.
- **Changed in v0.1.0:** Stage 4 wired `serverProjectCountProvider` to `DriftProjectRepository` for live project counts, updated `ServersListScreen` cards to open `/servers/:serverId/projects` (with a dedicated settings icon button opening `/servers/:serverId`), and added an **Open Projects** action to `ServerDetailsScreen`. See [docs/projects.md](projects.md).
- **Changed in v0.1.0:** Stage 6 wired `serverConnectionStatusProvider` to `SessionRegistry` so Server cards reflect truthful live connection status (`Connected` / `Connecting` / `Disconnected`).
