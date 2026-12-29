# Terminal Tabs

- **Version added:** v0.1.0
- **Status:** active

## Summary

Adds persisted, independent multi-tab SSH terminals per Project (`Product Requirements §5.4`): each tab owns its own SSH PTY shell session, cached in-memory `xterm3` buffer, Command Input draft, and current working path. Terminal output and live process state are never persisted.

## Input

- **Tab actions:** Create (defaulting to creating tab's `Last used path` with explicit `Project path` option), switch, rename, reorder (`Move left` / `Move right`), and close (confirming only when a command is running).
- **Persistence reads:** `TerminalTabs` table in Drift schema v4.

## Output

- **UI:** Horizontal scrollable `_TerminalTabStrip` inside `ProjectTerminalScreen` with active highlight, live status dot, rename/reorder menu, close button, and `+` New Tab button.
- **Storage writes:** Non-secret `TerminalTab` metadata (`id`, `projectId`, `name`, `sortOrder`, `currentPath`, `fontSize`, `maxScrollbackLines`, `isActive`).

## Flow

1. `ProjectTerminalScreen` calls `SessionRegistry.ensureProjectTabsLoaded`, creating a default `Terminal 1` tab if none exist.
2. Reopening after app restart instantiates brand-new **disconnected** controllers for saved tabs without claiming to restore old shell processes.
3. Switching tabs preserves each tab's live SSH session, `xterm3` scrollback, and unsent `draftCommandInput`.
4. Closing a running tab requires explicit confirmation via `AlertDialog`; idle tabs close immediately.

## Files

- `lib/features/terminal/domain/terminal_tab.dart` - `NewTabPathSource` enum and immutable `TerminalTab` model.
- `lib/features/terminal/domain/terminal_tab_repository.dart` - Pure-Dart tab persistence interface.
- `lib/features/terminal/data/drift_terminal_tab_repository.dart` - Drift v4 repository implementation.
- `lib/features/terminal/presentation/project_terminal_screen.dart` - Tab strip, new-tab path dialog, rename/reorder menu, and close confirmation.

## What it touches

- Drift schema v4 table: `terminal_tabs` (`ON DELETE CASCADE` on `projects.id`).
- `SessionRegistry` & `TerminalEmulatorCache`.

## Tests

- `test/core/storage/app_database_migration_v4_test.dart` - Real SQLite v3→v4 migration and cascade delete.
- `test/features/sessions/domain/session_registry_test.dart` - Tab persistence, path sources, rename/reorder, independent drafts, and restart semantics.
- `test/features/sessions/presentation/terminal_tabs_and_sessions_flow_test.dart` - Tab creation, idle direct close, and running close confirmation.
