# Projects & Project Settings

- **Version added:** v0.1.0
- **Status:** active

## Summary

Delivers Server-owned Project CRUD, independent copies across Servers, plain-text Project Notes, Project-specific Shortcut Groups/Commands, Manual/Auto Connect preferences, per-project background notification preference, duplication (excluding sessions/history), and stable contracts for Stage 5–7 Terminal integration (`docs/design/screens/projects.md`).

## Input

- **User/form inputs:** `serverId`, Project name, remote path, `ProjectType` (`laravel`, `node`, `flutter`, `custom`), optional `sshKeyId`, `ConnectionBehavior` (`manual`, `auto_connect`), `notifyOnCommandComplete`, editable/reorderable shortcut groups & commands, optional template seed, and plain-text notes.
- **Persistence reads:** `Projects`, `ProjectNotes`, `ProjectShortcutGroups`, `ProjectShortcuts` (Drift schema v3), and `SshKeyMetadataEntries`.

## Output

- **Screens:** `ProjectsListScreen` (`/servers/:serverId/projects`), `ProjectFormScreen` (`/servers/:serverId/projects/new`, `/servers/:serverId/projects/:projectId/edit`), `ProjectDetailsScreen` (`/servers/:serverId/projects/:projectId`), and `_DuplicateProjectDialog`.
- **Cross-feature integrations:** Live `ServerProjectCountProvider` on `ServersListScreen` & `ServerDetailsScreen`; `CompositeSshKeyUsageLookup` reporting both referencing Servers and Projects before key deletion.
- **Contracts for Stage 5–7:** `ProjectLaunchConfig`, `ShortcutInsertionRequest` (`autoExecute = false`), and `ShortcutInputBuffer.insertAtCursor`.

## Flow

1. Tapping a Server card on `/servers` opens `ProjectsListScreen` (`/servers/:serverId/projects`).
2. `ProjectManagementService.saveProject` validates via `ProjectValidator` and persists Project + Shortcut Groups/Items atomically via `DriftProjectRepository`.
3. `saveNote` persists plain-text notes separately in `project_notes`.
4. `duplicateProject` creates an independent Project copy with fresh IDs and copied shortcuts/groups, keeping `sshKeyId` only if that key still exists in the Key Library, while excluding terminal sessions and command history.
5. `deleteProject` removes the Project (cascading notes/shortcuts) without deleting its Server.

## Files

- `lib/features/projects/domain/project_type.dart` - `ProjectType` enhanced enum (`laravel`, `node`, `flutter`, `custom`).
- `lib/features/projects/domain/connection_behavior.dart` - `ConnectionBehavior` enhanced enum (`manual`, `auto_connect`).
- `lib/features/projects/domain/project.dart` - Immutable `Project` model.
- `lib/features/projects/domain/project_note.dart` - Immutable `ProjectNote` model.
- `lib/features/projects/domain/project_shortcut.dart` - `ProjectShortcut`, `ProjectShortcutGroup`, `ShortcutItemDraft`, and `ShortcutGroupDraft`.
- `lib/features/projects/domain/shortcut_insertion_contract.dart` - `ProjectLaunchConfig`, `ShortcutInsertionRequest`, and `ShortcutInputBuffer`.
- `lib/features/projects/domain/project_validator.dart` - `ProjectDraft`, `TemplateDraft`, `ProjectValidationErrorCode`, and `ProjectValidator`.
- `lib/features/projects/domain/project_repository.dart` - Pure-Dart `ProjectRepository` contract.
- `lib/features/projects/domain/project_management_service.dart` - Project, Note, Shortcut, Duplicate, and Template service.
- `lib/features/projects/data/drift_project_repository.dart` - Drift implementation of `ProjectRepository`, `ServerProjectCountProvider`, and `SshKeyUsageLookup`.
- `lib/features/projects/presentation/projects_providers.dart` - Riverpod DI providers and `TemplatesController`.
- `lib/features/projects/presentation/shortcut_groups_editor.dart` - Shared add/rename/remove/reorder shortcut groups & commands editor.
- `lib/features/projects/presentation/projects_list_screen.dart` - Server projects list and search.
- `lib/features/projects/presentation/project_form_screen.dart` - Add/Edit Project form with template picker and shortcut editor.
- `lib/features/projects/presentation/project_details_screen.dart` - Project details, notes editor, duplicate dialog, save-as-template, and delete.

## What it touches

- Drift schema v3 tables: `projects`, `project_notes`, `project_shortcut_groups`, `project_shortcuts`.
- `servers_providers.dart` (`serverProjectCountProvider`) and `ssh_keys_providers.dart` (`CompositeSshKeyUsageLookup`).
- `app_routes.dart` / `app_router.dart`, `servers_list_screen.dart`, `server_details_screen.dart`, `settings_shell_view.dart`.
- Does **not** create live SSH sessions, terminal tabs, or command history (Stages 5–6).
- **Changed in v0.1.0:** Stage 5 wired `ProjectsListScreen` card taps to open `ProjectTerminalScreen` (`/servers/:serverId/projects/:projectId/terminal`, with a dedicated settings icon button for `ProjectDetailsScreen`) and replaced the Stage 4 placeholder in `ProjectDetailsScreen` with an **Open Terminal** button. See [docs/terminal_session.md](terminal_session.md).

## Tests

- `test/core/storage/app_database_migration_v3_test.dart` - Real SQLite v2→v3 upgrade preserving v1/v2 rows and verifying FK rules.
- `test/features/projects/domain/project_models_test.dart` - Enum/JSON round-trips and `ShortcutInputBuffer.insertAtCursor` (`autoExecute == false`).
- `test/features/projects/domain/project_management_service_test.dart` - Validation, template application, notes, duplicate rules, live counts, composite key usage, and delete-preserves-server.
- `test/features/projects/presentation/projects_flow_test.dart` - End-to-end widget flow + Arabic RTL `LtrBoundary` remote path.
