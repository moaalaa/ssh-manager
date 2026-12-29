# Servers, SSH Trust, Key Library & Config Import — Screen Specification

- **Status:** Active specification for Stage 3 (`SSHM-15`)
- **Source requirements:** [Product Requirements §3.1–3.2, §6](../../idea/README.md)
- **Design contract:** [Design System](../design-system.md), [ADR-0005](../../architecture/adr/0005-ui-architecture-and-design-system.md)

This specification defines the 6 user-facing surfaces delivered in Stage 3 using the 11-point template from [README.md](README.md).

---

## 1. Servers List (`/servers`, via `ServersShellView`)

1. **Purpose & user task:** Main entry surface after onboarding and App Lock unlock; lets the user browse, search, filter by group or tag, manage groups/tags, and launch server creation, SSH Key Library, SSH Config Import, or Server Details.
2. **Entry / exit routes:** Root shell tab `/servers` inside `StatefulShellRoute.indexedStack`. Exits via `push` to `/servers/new`, `/servers/import-config`, `/keys`, or `/servers/:serverId`. Group/tag management opens in a native `showModalBottomSheet`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** Vertical `ListView` with safe horizontal screen padding (`context.spacing.screenHorizontal`), flow caption card at top, search `TextField` (visible `>= 3:1` border), quick action row (Import Config, Key Library, Manage Groups/Tags), horizontally scrollable group/tag filter chips, and spaced `AppSurfaceCard` server items separated by spacing (no stacked double borders). FloatingActionButton (`Add Server`) stays anchored bottom-end; keyboard dismissal works cleanly when scrolling.
4. **Components:** `AppSurfaceCard`, `AppEmptyState`, `AppButton`, `AppStatusBadge`, `LtrBoundary`, `FilterChip`/`ChoiceChip`.
5. **Data displayed & owner:** `ServerSummary` list (`server.name`, `user@host:port`, `group?.name`, `tags`, `projectCount` from `ServerProjectCountProvider` defaulting to `0` until Stage 4, `connectionStatus` from `ServerConnectionStatusProvider` defaulting to `ConnectionStatus.disconnected`), owned by `serversControllerProvider` (`AsyncNotifier`).
6. **Actions, validation & side effects:** Search by name/host/username/tag; toggle group/tag filters; clear filters; create/rename/delete groups and tags in modal sheet (deleting a group sets servers' `groupId` to `null` via FK `SET NULL`, never deleting servers); tap server card to open `/servers/:serverId`.
7. **States:** Loading (`CircularProgressIndicator`), empty (no servers yet, with CTA to Add Server or Import Config), filtered-empty (no matches with clear-filters CTA), populated, error with truthful retry message, disconnected status badge.
8. **Back behavior & state preservation:** Root tab preserves scroll position, search query, and filter chips across bottom-bar tab switches via `StatefulShellRoute.indexedStack`.
9. **Accessibility, localization & RTL/LTR:** All labels localized in EN/AR; 6-form Arabic CLDR pluralization for `projectCount`; `48dp` minimum touch targets; semantic labels on buttons/chips; `user@host:port` wrapped in `LtrBoundary`.
10. **Responsive behavior:** Single-column scrolling layout with `Wrap` for tags and chips so `2.0x` text scaling never overflows.
11. **Key tests:** Empty state CTA, populated list with `projectCount == 0` and `Disconnected`, search & group/tag filtering, group delete preserving server, Arabic RTL with LTR `user@host:port`.

---

## 2. Add / Edit Server (`/servers/new`, `/servers/:serverId/edit`)

1. **Purpose & user task:** Create or update a server's connection details, authentication method (password or shared SSH private key), optional group/tags, and run a truthful **Test Connection** without persisting unsaved form values.
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey`. Exits back (`pop`) on save or cancel. Optional link pushes `/keys` to import/pick a key. Trust/passphrase prompts use native `showDialog`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` with `AppBar` title (`Add Server` / `Edit Server`), `SensitiveScreenGuard` active whenever password secret reveal is toggled on, scrollable `ListView` with `resizeToAvoidBottomInset` and bottom spacing so Save/Test actions remain reachable above the keyboard.
4. **Components:** `AppSurfaceCard`, `AppButton` (outlined `Test Connection`, primary `Save`), `AppStatusBadge`, `LtrBoundary`, `SensitiveScreenGuard`, `SecretRevealController`, `TextFormField`s with `context.colors.inputBorder`.
5. **Data displayed & owner:** Draft form fields (`name`, `host`, `port` default `22`, `username`, `authMethod`, transient `password`, `sshKeyId`, `groupId`, `tagIds`), available groups/tags from `serversControllerProvider`, available SSH keys from `sshKeysControllerProvider`. Stored password is never pre-filled as plaintext; edit mode shows a truthful indicator that a password is already saved (leaving it blank preserves the existing password).
6. **Actions, validation & side effects:** `ServerValidator` validates name, host (non-empty, no whitespace), port (`1..65535`), username (non-empty, no whitespace), and auth config. **Test Connection** runs `ServerManagementService.testDraftConnection(...)` with zero DB/`SecretStore` persistence; if the key requires an unsaved passphrase, prompts via native dialog; if host key is unknown or changed, opens `HostTrustDialog`. **Save** persists server metadata to Drift, stores password strictly in `SecretStore` (or deletes password if switching to `privateKey`), and pops back.
7. **States:** Initial/blank or pre-populated edit, validation errors inline, testing (`isLoading` indeterminate button + honest status text), host-untrusted prompt, changed-fingerprint hard block, auth failed, passphrase required, network/timeout failure, test succeeded, save failure.
8. **Back behavior & state preservation:** Pops directly to caller without saving draft fields or persisting test-only passwords.
9. **Accessibility, localization & RTL/LTR:** Host, port, username, and SSH key fingerprint wrapped in `LtrBoundary`; numeric keyboard for port; password field obscured by default with 15-second auto-hide reveal toggle and `SensitiveScreenGuard`; `48dp` controls.
10. **Responsive behavior:** Scrollable single-column form; buttons laid out with `Wrap` so long Arabic labels or `2.0x` text scale never clip.
11. **Key tests:** Validation failures, password reveal + `SensitiveScreenGuard`, test connection without persisting draft, first-connection trust dialog + retest + save, changed-fingerprint blocking dialog, switch password → key auth cleaning `SecretStore`.

---

## 3. Server Details (`/servers/:serverId`)

1. **Purpose & user task:** Show full non-secret server configuration, trusted host fingerprint status (with explicit revoke), Edit and Delete actions, and a truthful Stage 4 Projects placeholder.
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey`. Exits to `/servers/:serverId/edit` or pops back to `/servers` after deletion.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` with server name in `AppBar` and edit/delete actions; scrollable `ListView` of spaced `AppSurfaceCard` sections (Connection Summary, Trusted Host Key, Projects coming in Stage 4).
4. **Components:** `AppSurfaceCard`, `AppStatusBadge`, `AppButton`, `LtrBoundary`, native confirmation `AlertDialog`.
5. **Data displayed & owner:** `ServerSummary` from `serversControllerProvider`, trusted `HostFingerprint` from `trustedHostRepositoryProvider`, Stage 4 `projectCount` (`0`).
6. **Actions, validation & side effects:** Edit navigates to `/servers/:serverId/edit`; Revoke Trusted Host Key confirms and removes the `TrustedHostFingerprint` entry; Delete confirms and removes server + tag links + stored password from `SecretStore` (leaving shared SSH key intact).
7. **States:** Loading, not-found fallback (`AppEmptyState` + Back action), populated (with or without trusted fingerprint), error.
8. **Back behavior & state preservation:** Pops back cleanly to `/servers` with list state preserved.
9. **Accessibility, localization & RTL/LTR:** `host`, `port`, `username`, `keyType`, and `SHA256:...` fingerprint rendered inside `LtrBoundary`.
10. **Responsive behavior:** Wrapping metadata rows and button bars safe at `2.0x` text scale.
11. **Key tests:** Displays metadata & `LtrBoundary` fingerprint, revoke trusted fingerprint, delete server confirmation, Stage 4 projects placeholder note.

---

## 4. Host Fingerprint Trust & Changed-Fingerprint Blocking Dialog (`HostTrustDialog`)

1. **Purpose & user task:** Present the remote server's SSH host key fingerprint for explicit user review on first connection, or strictly block and warn when a previously trusted fingerprint changes.
2. **Entry / exit routes:** Native modal `showDialog<bool>` (`barrierDismissible: false`); never a `go_router` route. Returns `true` only when the user explicitly confirms trust, otherwise `false`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `AlertDialog` with `SingleChildScrollView` body so long SHA-256 fingerprints and warning text scroll cleanly on compact screens or `2.0x` font scale.
4. **Components:** `AlertDialog`, `AppStatusBadge` (info for first connection, destructive warning for mismatch), `AppButton` / `TextButton`, `LtrBoundary`.
5. **Data displayed & owner:** `HostTrustDecision` (`host`, `port`, `presentedKeyType`, `presentedFingerprint`, optional `existingTrusted` for changed-fingerprint comparison).
6. **Actions, validation & side effects:** First connection offers `Cancel` and `Trust & Continue`. Changed fingerprint highlights a blocking warning explaining possible MITM/server rebuild, displays both **Previous** and **New** fingerprints side-by-side inside `LtrBoundary`, and offers `Cancel` (default focus) and destructive `Replace Trust`. Never auto-accepts silently.
7. **States:** First-connection trust (`unknownFirstConnection`) vs changed-fingerprint blocking (`mismatchChanged`).
8. **Back behavior & state preservation:** Android back returns `false` (connection remains aborted; nothing persisted).
9. **Accessibility, localization & RTL/LTR:** Monospace `SHA256:...` fingerprints and `host:port` inside `LtrBoundary`; clear semantic titles and warning tone.
10. **Responsive behavior:** `SingleChildScrollView` prevents dialog overflow; `SelectableText` lets users verify fingerprints carefully.
11. **Key tests:** First-connection cancel vs trust, changed-fingerprint shows both old and new fingerprints and aborts unless explicitly replaced.

---

## 5. SSH Key Library (`/keys`)

1. **Purpose & user task:** Shared library to import secure internal copies of private keys from device storage (never modifying the source file), inspect key type/fingerprint/passphrase status, replace key material, view referencing servers/projects, and safely delete keys.
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey` from Servers List, Server Form, or Settings. Native dialogs handle import name/passphrase, replace, and delete confirmation.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` with `AppBar` title (`SSH Key Library`) and `Import Key` action/FAB; scrollable `ListView` of `AppSurfaceCard` key entries showing name, `AppStatusBadge` key type (`Ed25519`/`RSA`/`ECDSA`/`Unknown`), `LtrBoundary` fingerprint, passphrase status (`Saved` / `Prompt on connect` / `None`), and Replace/Delete controls.
4. **Components:** `AppSurfaceCard`, `AppEmptyState`, `AppStatusBadge`, `AppButton`, `LtrBoundary`, native dialogs (`showDialog`).
5. **Data displayed & owner:** `List<SshKeyMetadata>` and usage lookups (`SshKeyUsageLookup`) owned by `sshKeysControllerProvider`. Raw key bytes and passphrases are never rendered in the list.
6. **Actions, validation & side effects:** **Import Key** opens `DeviceFilePicker`, inspects bytes off the UI isolate (`inspectPrivateKey`), prompts for key name + passphrase (if encrypted) with a checked-by-default `"Save passphrase securely"` opt-out checkbox, saves encrypted copy via `KeyMaterialStore` and metadata via `SshKeyMetadataRepository`. **Replace Key** overwrites material under the same `keyId` so references stay linked. **Delete Key** queries `SshKeyUsageLookup.findUsages(keyId)` and lists every referencing Server (and Project once Stage 4 ships) before deleting metadata + `SecretStore` / `.enc` material.
7. **States:** Loading, empty (with Import Key CTA), populated, invalid/unreadable key error, wrong passphrase error, delete-with-usages warning.
8. **Back behavior & state preservation:** Pops back to caller; cancelling file picker or passphrase dialog makes zero writes.
9. **Accessibility, localization & RTL/LTR:** Fingerprints inside `LtrBoundary`; passphrase field obscured; `48dp` targets.
10. **Responsive behavior:** Single-column scrolling cards with wrapping metadata badges and action buttons.
11. **Key tests:** Import key with passphrase opt-out, invalid key error, replace key preserving ID, delete confirmation listing referencing server names.

---

## 6. SSH Config Import Review (`/servers/import-config`)

1. **Purpose & user task:** Pick an OpenSSH `~/.ssh/config` file from device storage, parse supported fields (`Host`, `HostName`, `Port`, `User`, `IdentityFile`), clearly warn on unsupported directives (`ProxyJump`, `Include`, wildcards, invalid ports), let users review/edit entries and optionally import referenced private keys, and save selected servers.
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey` from Servers List. Exits back to `/servers` after saving or cancelling.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` with `AppBar` title (`Import SSH Config`) and `Choose File` action; scrollable `ListView` showing global warning cards (e.g., `Include`, wildcard hosts skipped), followed by selectable editable entry cards (`Checkbox`, alias/name, host, port, username, `IdentityFile` hint + attach/import key button, and per-entry warning banner for `ProxyJump` or unsupported directives), and a bottom Save Selected bar.
4. **Components:** `AppSurfaceCard`, `AppEmptyState`, `AppStatusBadge`, `AppButton`, `LtrBoundary`, `TextField`s.
5. **Data displayed & owner:** Parsed `SshConfigParseResult` and editable `List<ImportableServerDraft>` owned transiently by screen/controller state (nothing persisted until user taps **Save Selected**).
6. **Actions, validation & side effects:** Pick file via `DeviceFilePicker`; toggle include checkbox per entry; edit alias/name/host/port/username; optionally pick & import referenced private key file into `SshKeyLibraryService` (if `IdentityFile` was specified, user picks the actual file under Android Scoped Storage — no silent sibling reads); validate selected entries and save them to `ServerRepository` (updating `serversControllerProvider`). Entries with `ProxyJump` are unchecked by default and display a prominent warning stating direct reachability is required and `ProxyJump` is unsupported.
7. **States:** Initial empty prompt (`Choose ~/.ssh/config`), parsing indicator, no valid entries found (with global warnings visible), populated editable review list, save-in-progress, validation/error message, save success returning to `/servers`.
8. **Back behavior & state preservation:** Pops back without saving unconfirmed entries.
9. **Accessibility, localization & RTL/LTR:** Hosts, ports, usernames, `IdentityFile` paths, and directive names rendered inside `LtrBoundary`; prominent warning badges using `context.colors.warning`/`destructive` tokens (never hard-coded colors).
10. **Responsive behavior:** Scrollable single-column cards safe under keyboard and `2.0x` text scale.
11. **Key tests:** Pick file → review entries → explicit `ProxyJump` warning rendered & unchecked by default → edit entry → save selected creates servers cleanly.
