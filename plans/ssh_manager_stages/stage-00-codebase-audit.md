# Stage 0 — Read-Only Codebase Audit

- **Status:** Accepted
- **User Accepted:** Yes

## Objective

Establish a verified baseline between the agreed SSH Manager product specification, current documentation, Flutter scaffold, Android configuration, dependencies, and actual implementation. Identify exact implementation gaps, safe ownership boundaries, proposed data contracts, and decisions that must be resolved before implementation.

## Dependencies

- Product discovery decisions recorded in `docs/idea/README.md`.
- Audit instructions in `.ai/skills/splite-plan-to-stages/SKILL.md`.
- Repository guidelines in `.ai/guidelines/`.

## 1. Existing Implementation Status — Critical Findings

| Area | Verified current state | Consequence |
|---|---|---|
| Flutter app | `lib/main.dart` contains only a minimal MaterialApp/Scaffold and “Hello World!” | No product screens, navigation, state, or feature modules exist yet. |
| Dependencies | `pubspec.yaml` contains Flutter SDK, `material_ui: ^1.1.0` (resolved `1.14.0` — Flutter's official decoupled Material Design library from `flutter/packages`), `flutter_test`, and `flutter_lints` only | No database, router, state-management, secure-storage, SSH, terminal, localization, or notification packages are installed yet (all selections now approved in `ADR-0001`–`ADR-0012`). |
| Version | `0.1.0+1` | Documentation must use the version source; do not invent future feature versions. |
| Tests | No `test/` or `integration_test/` paths exist in the repository tree | Test harness and feature test structure must be established in an implementation stage. |
| Product docs | Requirements, screen inventory, design system, architecture proposal, code structure, and workflow documents exist | These are planning references; several explicitly remain proposals/inventory, not approved technical decisions. |
| Persistence | No database, models, repositories, migrations, or storage adapters exist | Local data design and migration strategy are greenfield. |
| Security | No secure storage, app lock, biometric/PIN flow, key library, or host fingerprint persistence exists | Security foundation must precede credential-bearing server workflows. |
| SSH | No SSH client, transport abstraction, PTY, host-key verification, or session registry exists | Server connection testing and terminal require a selected and verified SSH foundation. |
| Terminal | No terminal renderer, terminal emulator, input controller, or terminal tests exist | Interactive terminal is a major dedicated implementation stage; a plain text log is not sufficient. |
| Android manifest | Generated manifest has no Internet, foreground-service, notification, biometric, or screenshot-protection declarations | Required platform permissions/capabilities must be evaluated and added only with their owning features. |
| Android host | `MainActivity.kt` is the default FlutterActivity | Native Android integration is not implemented. |
| SFTP | Product requirements explicitly defer SFTP File Manager | Keep it in Phase B; no Phase A dependency on SFTP-specific code. |

## 2. Verified Reusable Widgets, Services & Persistence Assets

| Verified path | Current contract | Reuse decision |
|---|---|---|
| `lib/main.dart` | Minimal app entry point and root widget | Preserve the entry point concept; replace scaffold composition when Stage 1 is accepted. |
| `pubspec.yaml` | Flutter SDK, `material_ui` (`^1.1.0`, resolved `1.14.0` — official decoupled Material library), Flutter test SDK, lints | Retain `material_ui` as the structural/accessibility foundation per approved [ADR-0005](../../docs/architecture/adr/0005-ui-architecture-and-design-system.md). |
| `android/app/src/main/AndroidManifest.xml` | Generated launcher Activity and Flutter embedding metadata | Extend only for justified Android feature requirements. |
| `android/app/src/main/kotlin/com/example/ssh_manager/MainActivity.kt` | Default FlutterActivity | Keep unless a concrete platform-channel/service integration requires changes. |
| `docs/design/design-system.md` | Approved hybrid direction; tokens and component catalog remain unapproved | Use as visual direction; resolve values and APIs through decisions. |
| `docs/design/screens/README.md` | Initial screen inventory | Validate and expand into screen specifications before implementing each screen. |
| `docs/architecture/code-structure.md` | Proposed feature-first structure | Review and freeze boundaries in Stage 1; do not create empty directories to mirror the diagram. |

No reusable application-level widgets, business services, repositories, models, enums, state controllers, database schemas, migrations, SSH adapters, or tests were found in the current `lib/` / test inventory.

## 3. Spec-to-Code Inventory Mapping

| Product area | Current implementation | Required ownership / gap | Planned stage |
|---|---|---|---|
| App bootstrap, navigation, themes, localization | Scaffold only | App shell, route model, app/terminal themes, Arabic RTL + English LTR, shared semantic tokens | 1 |
| App lock and local data | None | Versioned local persistence, secure secret store, biometric/PIN lock, timeout policy | 2 |
| SSH keys and credentials | None | Key library, password/key auth, passphrase policy, secure references | 2–3 |
| Servers, groups, tags | None | Server CRUD, grouping/tagging, validation, connection status | 3 |
| SSH trust and connectivity | None | Direct SSH transport, host fingerprint trust/change handling, test connection, SSH config import | 3 |
| Projects and templates | None | Project CRUD, templates, duplicate behavior, notes, connection preference | 4 |
| PTY and terminal core | None | Interactive shell, truthful connection/command states, rendering, multiline input and keyboard toolbar | 5 |
| Terminal tabs and active sessions | None | Independent sessions per tab, saved tab metadata, concurrency limit, background lifecycle and notifications | 6 |
| Terminal productivity | None | Shortcuts/variables, autocomplete, output search, copy/paste, ANSI behavior, dangerous-command warnings | 7 |
| App-wide workflows | None | Onboarding, global search, settings, diagnostics, encrypted backup, JSON config transfer | 8 |
| Quality/release | No tests or product QA | Full regression, accessibility, localization, security, performance, Android release checks | 9 |
| SFTP File Manager | Explicitly deferred; no implementation | Separate SFTP feature after SSH/session foundation | Phase B |

## 4. Exact Implementation Gap List

1. Establish and approve technical choices, application boundaries, design tokens, localization, and navigation foundation.
2. Establish secure local persistence, schema versioning/migrations, secret storage, and mandatory app lock.
3. Implement SSH credentials/key lifecycle, server configuration, host trust, test connection, groups/tags, and SSH config import.
4. Implement project configuration, project templates, duplication, notes, and connection preferences.
5. Implement actual interactive SSH PTY terminal and truthful terminal interaction.
6. Implement independent terminal tabs, session registry, concurrency limits, background behavior, and command notifications.
7. Implement shortcuts, variable resolution, terminal search/selection/clipboard, autocomplete, and dangerous-command protection.
8. Implement onboarding, global search, settings, diagnostics, encrypted backup/restore, and non-secret JSON import/export.
9. Complete cross-feature QA, security/accessibility/localization/performance validation, and release readiness.
10. Keep SFTP File Manager isolated in the reserved Phase B track.

## 5. Proposed Enum & Schema Freeze

These are candidate domain contracts for review, not permission to implement before Stage 0 acceptance. Final fields and relationships must be specified before migrations.

### Candidate enhanced enums

All persisted enum values must be explicit stable strings; never persist `.index`.

- `AuthMethod`: `password`, `private_key`.
- `ConnectionBehavior`: `manual`, `auto_connect`.
- `ConnectionStatus`: `disconnected`, `connecting`, `connected`, `reconnecting`, `failed`.
- `ProjectType`: `laravel`, `node`, `flutter`, `custom`.
- `TerminalTheme`: `dark`, `light`, `dracula`, `nord`, `one_dark`.
- `AppLockTimeout`: `immediately`, `30_seconds`, `1_minute`, `5_minutes`, `15_minutes`.
- Additional enums such as session state, key format, shortcut scope, risk level, and backup format should be introduced only if they represent genuinely fixed domain values and their ownership is agreed.

### Candidate local entities

- Server, ServerGroup, ServerTag / server-tag relation.
- Project, ProjectTemplate.
- SshKey metadata/reference (key bytes remain in secure storage or protected app-private file strategy; never plain configuration storage).
- ShortcutGroup, Shortcut, ShortcutVariable.
- TerminalTab metadata/preferences (not shell process state or terminal output).
- AppSettings and ProjectSettings.
- TrustedHostFingerprint.
- Sanitized DiagnosticEntry.
- Versioned database schema/migration metadata.

### Secret and transient-data boundaries

- Passwords, private-key material, and passphrases must never enter plaintext SQLite, JSON export, SharedPreferences, or logs.
- Secure storage should expose explicit interfaces and be testable with fakes.
- Terminal output and live shell process state remain in memory only and must never be written to local persistence.
- Encrypted backup is the only portable format allowed to contain secrets, protected by a user-chosen backup password and a reviewed cryptographic format.
- Readable JSON export excludes all secrets.

### Reserved Phase B boundary

SFTP-specific models, transfer-job schemas, services, and UI are not part of Phase A and must not be introduced as placeholders in Phase A.

## 6. Open Decisions

All items `SSHM-01`–`SSHM-17` (plus Localization in [ADR-0003](../../docs/architecture/adr/0003-localization-and-directionality.md)) and Stage 0 itself are **Accepted** (`User Accepted: Yes`) by the Product Owner and recorded in `docs/architecture/adr/`.

| ID | Topic | Confirmed Decision | ADR Reference | Confirmed? |
|---|---|---|---|---|
| SSHM-01 | State management | `flutter_riverpod: ^3.5.0` without code generation; idiomatic Riverpod 3 APIs only; pure-Dart domain/data/SSH layers. | [ADR-0001](../../docs/architecture/adr/0001-state-management-riverpod.md) | Yes |
| SSHM-02 | Navigation | `go_router: ^18.2.1`, 3-tab bottom `NavigationBar` (`Servers`, `Sessions`, `Settings`), full-screen pushed Projects/Terminal routes, native overlays, Terminal tabs NOT routes. | [ADR-0002](../../docs/architecture/adr/0002-navigation-go-router.md) | Yes |
| SSHM-03 | Local database | Drift (`drift` + `drift_flutter` + `sqlite3_flutter_libs`) starting in Stage 2; `drift_dev` codegen scoped strictly to DB layer; lightweight UI prefs use `shared_preferences` (`ADR-0007`). | [ADR-0008](../../docs/architecture/adr/0008-local-database-drift.md) | Yes |
| SSHM-04 | Secure storage | `flutter_secure_storage` v10 (`RSA-OAEP` + `AES-GCM` Android Keystore, `android:allowBackup="false"`) plus Keystore-wrapped AES-GCM app-private files for oversized private keys (Stage 2). | [ADR-0009](../../docs/architecture/adr/0009-security-storage-app-lock-and-backup-crypto.md) | Yes |
| SSHM-05 | SSH engine | `dartssh2` (`^4.5.1`) pure-Dart client behind domain transport interface, isolate-offloaded key decryption, explicit `onVerifyHostKey` SHA-256 verification, PTY + SFTPv3-ready (Stage 3). | [ADR-0010](../../docs/architecture/adr/0010-ssh-engine-and-config-import.md) | Yes |
| SSHM-06 | Terminal renderer | `xterm3` (`^6.4.0`, headless Dart emulation core + 60fps Flutter `TerminalView`) behind our own `TerminalSession` contract (Stage 5). | [ADR-0011](../../docs/architecture/adr/0011-terminal-renderer-limits-and-command-history.md) | Yes |
| SSHM-07 | Background sessions | Android Foreground Service using `specialUse` type + `PROPERTY_SPECIAL_USE_FGS_SUBTYPE` (avoids `dataSync` 6h cap); choose `flutter_foreground_task` vs thin Kotlin service in Stage 6 spike. | [ADR-0012](../../docs/architecture/adr/0012-background-sessions-notifications-haptics-and-screen-specs.md) | Yes |
| SSHM-08 | App lock implementation | `local_auth` v3 (`FlutterFragmentActivity` + `BiometricPrompt`) + app-managed 6-digit (or 4–8 digit) fallback PIN hashed with Argon2id + progressive cooldown after 5 failed tries (`30s → 1m → 5m`), no auto-wipe (Stage 2). | [ADR-0009](../../docs/architecture/adr/0009-security-storage-app-lock-and-backup-crypto.md) | Yes |
| SSHM-09 | Session limit | Initial testing default max `5` active sessions (configurable `1–15`, never auto-evicting); tune after Stage 9 profiling. | [ADR-0011](../../docs/architecture/adr/0011-terminal-renderer-limits-and-command-history.md) | Yes |
| SSHM-10 | Terminal output cap | Scrollback lines (`maxLines`), memory-only, initial default `5,000` lines/tab (configurable `1,000–25,000`, oldest trimmed first); tune after Stage 9 profiling. | [ADR-0011](../../docs/architecture/adr/0011-terminal-renderer-limits-and-command-history.md) | Yes |
| SSHM-11 | Command history | Reconciled with `docs/idea/README.md` §15.3: local, Project-level persistent across restarts, shared across Project tabs, insert-only, excluded from duplication, capped at `500` entries/Project (FIFO + consecutive dedupe), skipping no-echo/password input (Stage 7). | [ADR-0011](../../docs/architecture/adr/0011-terminal-renderer-limits-and-command-history.md) | Yes |
| SSHM-12 | Backup cryptography | Versioned authenticated-encryption envelope using Argon2id (OWASP memory-hard KDF, random 16B salt) + AES-256-GCM (random 12B nonce, 128-bit tag) via `cryptography` + `cryptography_flutter`; JSON export strictly excludes secrets (Stages 2 & 8). | [ADR-0009](../../docs/architecture/adr/0009-security-storage-app-lock-and-backup-crypto.md) | Yes |
| SSHM-13 | SSH config import | Parse `Host`, `HostName`, `Port`, `User`, `IdentityFile` with explicit user-visible warnings for unsupported `ProxyJump`, `Include`, and wildcards (Stage 3). | [ADR-0010](../../docs/architecture/adr/0010-ssh-engine-and-config-import.md) | Yes |
| SSHM-14 | UI tokens/components | Retain official `material_ui`, owned `ThemeExtension` tokens (Neutral Zinc/Slate + Blue accent, 5 independent terminal themes), 4 Stage 1 primitives only, hybrid tactile motion (`0ms` press-scale ~`0.97` + springs at `150–250ms`), Reduce Motion, truthful SSH feedback. | [ADR-0005](../../docs/architecture/adr/0005-ui-architecture-and-design-system.md) | Yes |
| SSHM-15 | Screen specification order | Specify primary flow screens first (`Servers → Projects → Project Terminal`) right before their owning stages, then supporting screens before their stages. | [ADR-0012](../../docs/architecture/adr/0012-background-sessions-notifications-haptics-and-screen-specs.md) | Yes |
| SSHM-16 | Android minimum support | Pin `minSdk = 29` (Android 10) and set final `namespace`/`applicationId = "com.mix_code.ssh_manager"` in Stage 1 (`android/app/build.gradle.kts` + `MainActivity.kt` package move; `FlutterActivity` → `FlutterFragmentActivity` stays in Stage 2). Keep `compileSdk`/`targetSdk` inheriting `flutter.*` (`36`). | [ADR-0004](../../docs/architecture/adr/0004-minimum-android-sdk.md) | Yes |
| SSHM-17 | Haptics and notification behavior | `flutter_local_notifications` with separate channels (persistent active-sessions channel vs per-Project background-only command-completion channel) + Flutter `HapticFeedback` honoring app-level toggle (Stages 6–8). | [ADR-0012](../../docs/architecture/adr/0012-background-sessions-notifications-haptics-and-screen-specs.md) | Yes |

*Note: Localization strategy (not originally assigned an `SSHM-*` ID in Stage 0) is approved in [ADR-0003](../../docs/architecture/adr/0003-localization-and-directionality.md) (`gen-l10n` + ARB + `LtrBoundary`), code organization in [ADR-0006](../../docs/architecture/adr/0006-code-organization-and-boundaries.md), and Stage 1 `shared_preferences` UI persistence + testing foundation (`v0.1.0` doc version) in [ADR-0007](../../docs/architecture/adr/0007-preferences-boundary-and-testing-foundation.md).*

## 7. Out of Scope for Stage 0

- Dart/Flutter source changes.
- Local database schemas, migrations, or persisted data.
- Tests or test harness changes.
- `pubspec.yaml`, Gradle, manifest, or other configuration changes.
- Any edits under `docs/`.
- Any implementation of Phase A or Phase B.
- Any SFTP-specific Phase A dependency.

## 8. Verification & Exit Criteria

- [x] Read the staged-planning skill and repository guidelines.
- [x] Inspect all current product, design, architecture, and workflow documents.
- [x] Inspect current `lib/`, `pubspec.yaml`, Android manifest/build configuration, and native Activity.
- [x] Verify current test/integration-test inventory and package dependencies.
- [x] Map product requirements to current code and proposed implementation stages.
- [x] Identify candidate models/enums and strict secret/transient-data boundaries.
- [x] Separate explicitly deferred SFTP into a reserved track.
- [x] User confirms/accepts Stage 0 and open decisions SSHM-01–SSHM-17.

## Stage 0 Result

The repository is currently a Flutter starter scaffold, not a partially implemented SSH client. The approved hybrid visual direction and product requirements are documented, and all Stage 0 decisions (`SSHM-01`–`SSHM-17` plus Localization) are now accepted and recorded in `ADR-0001`–`ADR-0012`.

**Gate cleared:** Stage 0 is accepted (`User Accepted: Yes`). Stage 1 (`stage-01-technical-foundation.md`) is unblocked and ready to begin on explicit Product Owner authorization.