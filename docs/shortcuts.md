# Shortcuts (Global & Project)

**Version added:** `v0.1.0` (Stage 7)

## Overview

SSH Manager supports both **Global Shortcuts** (shared across all Projects, Drift schema v5) and **Project Shortcuts** (per-Project, Drift schema v3), organized into Groups with Favorites support.

## Safety Contract

- Every Shortcut represents a **single command** (multiline scripts are rejected).
- Selecting a Shortcut **inserts** the resolved command at the current Command Input cursor via `ShortcutInputBuffer.insertAtCursor` with `autoExecute: false`.
- Shortcuts **never execute automatically**. The user must review and explicitly press Enter / Send.
- The **Shortcuts Bottom Sheet** is closed by default to maximize terminal space and closes automatically after insertion.

## Variables

Built-in placeholders resolve against the active Project/Server context:
- `{project_path}` — active tab's current remote working directory (falling back to `project.remotePath`)
- `{project_name}` — active Project name
- `{server_host}` — owning Server host

Any other `{name}` placeholder is extracted as a custom variable. When selected, a prompt collects validated non-empty single-line values before inserting the command for review.

## Key Files

- [global_shortcut.dart](../lib/features/shortcuts/domain/global_shortcut.dart)
- [shortcut_variable_resolver.dart](../lib/features/shortcuts/domain/shortcut_variable_resolver.dart)
- [drift_global_shortcut_repository.dart](../lib/features/shortcuts/data/drift_global_shortcut_repository.dart)
- [global_shortcuts_screen.dart](../lib/features/shortcuts/presentation/global_shortcuts_screen.dart)
- [shortcuts_bottom_sheet.dart](../lib/features/shortcuts/presentation/shortcuts_bottom_sheet.dart)
