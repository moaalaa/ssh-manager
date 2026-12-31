# Shortcuts Browser & Editor — Screen Specification

- **Status:** Active specification for Stage 7 (`SSHM-15`)
- **Source requirements:** [Product Requirements §4.1–4.3](../../idea/README.md)
- **Design contract:** [Design System](../design-system.md), [ADR-0005](../architecture/adr/0005-ui-architecture-and-design-system.md)

This specification defines the Stage 7 **Shortcuts Bottom Sheet** (inside `ProjectTerminalScreen`) and the **Global Shortcuts** management screen (`/shortcuts`).

---

## 1. Shortcuts Bottom Sheet (inside `ProjectTerminalScreen`)

1. **Purpose & user task:** Give fast, keyboard-space-friendly access to Favorite, Project, and Global single-command shortcuts so the user can compose commands quickly without ever auto-executing them.
2. **Entry / exit routes:** Opened via the Shortcuts button (`Key('terminal_shortcuts_button')`) inside `ProjectTerminalScreen`; closed by default. Selecting a shortcut closes the sheet after resolving variables and inserting the command at the current Command Input cursor. Secondary action opens `/shortcuts` to manage Global Shortcuts.
3. **Layout & hierarchy:** Modal `BottomSheet` (`DraggableScrollableSheet` / bounded height) with a handle, header + **Manage Global** button, and scrollable sections:
   - **Favorites** (combined Global + Project shortcuts marked favorite)
   - **Project Shortcuts** (grouped by Project Shortcut Groups)
   - **Global Shortcuts** (grouped by Global Shortcut Groups)
4. **Components:** `AppSurfaceCard`, `AppButton`, `AppEmptyState`, `LtrBoundary` (for monospace command previews).
5. **Data displayed & owner:** `GlobalShortcutGroup` list from `globalShortcutGroupsProvider` (Drift schema v5) and `ProjectShortcutGroup` list from `projectShortcutGroupsProvider(projectId)` (Drift schema v3).
6. **Actions, validation & side effects:**
   - Selecting a shortcut resolves built-in variables `{project_path}`, `{project_name}`, and `{server_host}` against the active Project/Server context.
   - If custom `{variable}` placeholders remain, a native `AlertDialog` prompts for each value (rejecting blank or newline characters), then inserts the resolved single command at the current cursor position via `ShortcutInputBuffer.insertAtCursor`.
   - **Never auto-executes** (`autoExecute: false`).
   - Triggers `AppHaptics.selectionClick()` when haptics are enabled.
7. **States:** Loading, empty (no shortcuts configured yet), populated (with optional Favorites section), custom variable prompt dialog with inline validation errors.
8. **Back behavior & state preservation:** Dismissing the sheet leaves the active terminal tab, SSH session, and Command Input draft intact.
9. **Accessibility, localization & RTL/LTR:** UI labels and section headings localize cleanly in EN/AR; command previews stay strictly **LTR** via `LtrBoundary`.
10. **Responsive behavior:** Scrollable sheet respects safe areas and keyboard insets.
11. **Key tests:** Sheet closed by default, Favorites section displays combined favorites, built-in variable resolution, custom variable prompt + validation, cursor insertion without auto-execution.

---

## 2. Global Shortcuts Manager (`/shortcuts`)

1. **Purpose & user task:** Create, edit, organize into groups, star as favorites, and delete reusable Global Shortcuts available across all Projects and Servers.
2. **Entry / exit routes:** Pushed onto `rootNavigatorKey` from **Settings → Global Shortcuts** or from the Shortcuts Bottom Sheet (**Manage Global**).
3. **Layout & hierarchy:** `Scaffold` with AppBar (`+ Group` action), scrollable list of Group cards containing their shortcuts (name, monospace LTR command preview, favorite star toggle, edit/delete actions) and an empty state when no groups exist.
4. **Components:** `AppSurfaceCard`, `AppButton`, `AppEmptyState`, `LtrBoundary`, native `AlertDialog` forms and delete confirmation dialogs.
5. **Data displayed & owner:** `GlobalShortcutGroups` & `GlobalShortcuts` tables in Drift schema v5 via `DriftGlobalShortcutRepository`. Zero secrets allowed.
6. **Actions, validation & side effects:**
   - Validates group name (non-empty), shortcut name (non-empty), and command (non-empty single-line command; rejects multiline scripts per §4.1).
   - Delete confirmation required before removing a group (cascades its shortcuts) or shortcut.
7. **States:** Loading, empty, populated, validation error, delete confirmation.
8. **Back behavior & state preservation:** Pops cleanly back to Settings or `ProjectTerminalScreen` without interrupting active SSH sessions.
9. **Accessibility, localization & RTL/LTR:** Localized EN/AR headings/buttons; command text rendered LTR; 48dp touch targets on icon buttons.
10. **Responsive behavior:** Single-column scrollable card layout with generous spacing.
11. **Key tests:** Add group, add single-command shortcut, reject multiline command, toggle favorite, delete shortcut.
