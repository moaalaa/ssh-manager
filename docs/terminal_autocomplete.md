# Terminal Autocomplete

**Version added:** `v0.1.0` (Stage 7)

## Overview

`TerminalAutocompleteEngine` provides contextual command, path, shortcut, and history suggestions while typing in Command Input.

## Sources

1. **Project Command History** (matching prefixes for the active Project)
2. **Shortcuts** (Project and Global shortcuts matching typed text)
3. **Project-Type & Common Shell Commands** (`laravel`, `node`, `flutter`, `custom`)
4. **Paths** (when the active token starts with `/`, `./`, `../`, or `~/`, drawing from current tab path, Project path, and paths observed in retained output)

## Insert-Only Guarantee

Tapping an autocomplete chip inserts or completes the active token at the cursor position and **never executes** the command automatically.

## Key Files

- [terminal_autocomplete.dart](../lib/features/terminal/domain/terminal_autocomplete.dart)
- [project_terminal_screen.dart](../lib/features/terminal/presentation/project_terminal_screen.dart)
