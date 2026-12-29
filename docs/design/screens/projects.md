# Projects, Templates & Project Settings — Screen Specification

- **Status:** Active specification for Stage 4 (`SSHM-15`)
- **Source requirements:** [Product Requirements §3.3–3.6, §4.1–4.2, §5.6, §5.8](../../idea/README.md)
- **Design contract:** [Design System](../design-system.md), [ADR-0005](../architecture/adr/0005-ui-architecture-and-design-system.md)

This specification defines the 5 user-facing surfaces delivered in Stage 4 using the 11-point template from [README.md](README.md).

---

## 1. Projects List (`/servers/:serverId/projects`)

1. **Purpose & user task:** Primary view after tapping a Server in the Servers list; lets users browse, search, create, and open Projects owned by that Server, jump to Server Details, or manage Project Templates.
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey`. Exits to `/servers/:serverId` (Server Details), `/servers/:serverId/projects/new`, `/servers/:serverId/projects/:projectId`, or `/templates`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` with Server name in `AppBar` plus actions for Server Settings and Templates; vertical `ListView` with Server endpoint card (`LtrBoundary`), search `TextField`, and spaced `AppSurfaceCard` project items; bottom-end `FloatingActionButton.extended` (`Add Project`).
4. **Components:** `AppSurfaceCard`, `AppEmptyState`, `AppButton`, `AppStatusBadge`, `LtrBoundary`, `TextField`.
5. **Data displayed & owner:** `List<Project>` filtered by `searchQuery` for `serverId`, owned by `projectsForServerControllerProvider(serverId)`. Each card displays Project name, `LtrBoundary` remote path, `ProjectType` badge, `ConnectionBehavior` badge (`Manual` / `Auto Connect`), and truthful `ConnectionStatus.disconnected` badge until Stage 5/6.
6. **Actions, validation & side effects:** Search by name/path/type; tap card to open Project Details; tap Server Details icon to edit/delete/view trust on the owning Server; tap Templates icon to browse/manage templates.
7. **States:** Loading, server-not-found fallback, empty (no projects yet with Add Project CTA), filtered-empty (with Clear Filters CTA), populated, error with Retry.
8. **Back behavior & state preservation:** Pops cleanly back to `/servers` with Servers list scroll & filter state preserved.
9. **Accessibility, localization & RTL/LTR:** EN/AR strings; remote paths wrapped in `LtrBoundary`; `48dp` targets; semantic headers/buttons.
10. **Responsive behavior:** Single-column scrolling layout with `Wrap` for badges so `2.0x` text scale never overflows.
11. **Key tests:** Empty CTA, populated card metadata with `LtrBoundary` remote path, search filtering, navigation to Create/Details/Server Details.

---

## 2. Add / Edit Project (`/servers/:serverId/projects/new`, `/servers/:serverId/projects/:projectId/edit`)

1. **Purpose & user task:** Create or edit a Project associated with a Server, optionally starting from a built-in (`Laravel`, `Node`, `Flutter`, `Custom`) or custom Template, configuring remote path, SSH key reference, `Manual` / `Auto Connect` behavior, per-project command-completion notification toggle, and editable/reorderable shortcut groups & commands.
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey`. Exits back (`pop`) on save or cancel.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` with `AppBar` title (`Add Project` / `Edit Project`), scrollable `ListView` of spaced `AppSurfaceCard` sections (Template Picker on create, Core Config, Connection & Notifications, Shortcut Groups & Items Editor, Save button).
4. **Components:** `AppSurfaceCard`, `AppButton`, `AppStatusBadge`, `LtrBoundary`, `DropdownButtonFormField`, `ChoiceChip`, `SwitchListTile`, inline shortcut/group editor controls.
5. **Data displayed & owner:** Draft form fields (`name`, `remotePath`, `projectType`, `sshKeyId`, `connectionBehavior`, `notifyOnCommandComplete`, `shortcutGroups`), available templates from `templatesControllerProvider`, available keys from `sshKeysControllerProvider`.
6. **Actions, validation & side effects:** Choosing a template replaces the draft's shortcut groups/items and project type (fully editable before saving: add/rename/remove/reorder groups & shortcuts, toggle favorite). `ProjectValidator` validates non-empty name (`<= 100`), non-empty single-line remote path without null bytes, and non-empty shortcut group/item names & commands. Saving persists Project + shortcut groups/items atomically in Drift; independent copies of the same logical project on different Servers are supported without any tenant/environment model.
7. **States:** Loading (edit mode), blank or pre-populated draft, inline validation errors, saving indicator.
8. **Back behavior & state preservation:** Pops without persisting unsaved draft changes.
9. **Accessibility, localization & RTL/LTR:** Remote path and command text fields wrapped in `LtrBoundary`; monospace font for commands/paths; `48dp` targets.
10. **Responsive behavior:** Scrollable single-column cards with wrapping chips and action buttons safe at `2.0x` text scale.
11. **Key tests:** Apply Laravel template → edit/reorder shortcuts → save; validation failures; edit keeps existing shortcut IDs/notes intact; Arabic RTL `LtrBoundary` remote path.

---

## 3. Project Details, Notes & Settings (`/servers/:serverId/projects/:projectId`)

1. **Purpose & user task:** Show full Project configuration, a truthful Stage 5 Terminal placeholder, separately persisted plain-text Project Notes editor, read-only Shortcuts/Groups preview, **Save as Template**, **Duplicate Project**, **Edit**, and **Delete** (explicitly preserving the owning Server).
2. **Entry / exit routes:** Full-screen `GoRoute` pushed onto `rootNavigatorKey`. Exits to `/servers/:serverId/projects/:projectId/edit`, or pops back after deletion. Duplicate and Save-as-Template open native `showDialog`.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `Scaffold` with Project name in `AppBar` and Edit/Delete actions; scrollable `ListView` of spaced `AppSurfaceCard` sections (Summary, Terminal placeholder, Project Notes editor with Save button, Shortcuts preview, Actions: Duplicate / Save as Template).
4. **Components:** `AppSurfaceCard`, `AppStatusBadge`, `AppButton`, `LtrBoundary`, multiline `TextField`, native dialogs.
5. **Data displayed & owner:** `ProjectDetails` (`project`, `note`, `shortcutGroups`, optional `sshKeyName`) owned by `projectDetailsProvider(projectId)` / `ProjectManagementService`.
6. **Actions, validation & side effects:** **Save Notes** persists plain text in `project_notes` independently of Terminal Output/History. **Save as Template** saves a secret-free custom template copied from the project's shortcut groups/items. **Duplicate Project** opens `DuplicateProjectDialog`. **Delete** confirms and removes the Project (cascading notes/shortcuts) while NEVER deleting the owning Server.
7. **States:** Loading, not-found fallback, populated, notes-saved feedback snackbar, error.
8. **Back behavior & state preservation:** Pops back to Projects list cleanly.
9. **Accessibility, localization & RTL/LTR:** Remote path and shortcut commands inside `LtrBoundary`; Notes field follows app locale directionality.
10. **Responsive behavior:** Scrollable single-column layout safe under keyboard and `2.0x` text scale.
11. **Key tests:** Save plain-text notes independently, Save as Template, Duplicate Project to second server, Delete Project leaves Server intact.

---

## 4. Duplicate Project Dialog (`DuplicateProjectDialog`)

1. **Purpose & user task:** Duplicate a Project's configuration, shortcut groups/items, and valid SSH key reference onto a selected destination Server with an editable name and remote path — explicitly excluding terminal sessions and command history.
2. **Entry / exit routes:** Native modal `showDialog` (`AlertDialog`); never a `go_router` route.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `AlertDialog` with `SingleChildScrollView` containing destination Server dropdown, name `TextField`, `LtrBoundary` remote path `TextField`, and explanatory copy stating sessions/history are excluded.
4. **Components:** `AlertDialog`, `DropdownButtonFormField`, `TextField`, `LtrBoundary`, `AppButton`.
5. **Data displayed & owner:** Source `Project` defaults and all available `Server`s from `serversControllerProvider`.
6. **Actions, validation & side effects:** Validates non-empty name & remote path, calls `ProjectManagementService.duplicateProject(...)`, refreshes both Servers list project counts and source/destination Projects lists.
7. **States:** Initial pre-filled draft, inline validation errors, submitting.
8. **Back behavior & state preservation:** Cancel/back closes dialog without creating a duplicate.
9. **Accessibility, localization & RTL/LTR:** Remote path inside `LtrBoundary`.
10. **Responsive behavior:** `SingleChildScrollView` avoids overflow under keyboard or `2.0x` text scale.
11. **Key tests:** Duplicates config + shortcuts + valid key reference onto another Server; clears missing key reference gracefully.

---

## 5. Project Templates Browser & Editor (`/templates`, `/templates/new`, `/templates/:templateId/edit`)

1. **Purpose & user task:** Browse built-in (`Laravel`, `Node`, `Flutter`, `Custom`) and user-created custom Project Templates; create, edit, and delete custom templates with full shortcut/group add, rename, remove, and reorder support. Templates never store credentials or secrets.
2. **Entry / exit routes:** Full-screen `GoRoute`s pushed onto `rootNavigatorKey` from Projects List or Settings.
3. **Layout, hierarchy, scrolling, safe areas & keyboard:** `TemplatesScreen` displays grouped cards (Built-in read-only badge vs Custom with Edit/Delete actions) + `Add Template` FAB. `TemplateFormScreen` provides name, `ProjectType`, description, and the shared shortcut groups/items editor.
4. **Components:** `AppSurfaceCard`, `AppStatusBadge`, `AppButton`, `AppEmptyState`, `LtrBoundary`, shared shortcut group editor widget.
5. **Data displayed & owner:** `List<ProjectTemplate>` (built-in + Drift-backed custom templates) owned by `templatesControllerProvider`.
6. **Actions, validation & side effects:** Built-in templates are read-only (cannot be deleted or mutated). Custom templates support full CRUD and secret-free shortcut/group management.
7. **States:** Loading, populated (built-in always present), empty custom hint, validation errors, delete confirmation.
8. **Back behavior & state preservation:** Pops cleanly back to caller.
9. **Accessibility, localization & RTL/LTR:** Commands inside `LtrBoundary`; `48dp` targets.
10. **Responsive behavior:** Single-column scrolling layout safe at `2.0x` text scale.
11. **Key tests:** Browse built-in templates, create custom template with groups/shortcuts, edit & delete custom template.
