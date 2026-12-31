# Terminal Output Search & Clipboard

**Version added:** `v0.1.0` (Stage 7)

## Output Search

- Searches **only** the current tab's currently retained in-memory output buffer (`xterm3` `Terminal.search` backed by `TerminalController.setSearchHighlights`).
- Historical output from ended sessions is never searched because Terminal Output is never persisted.
- Inline LTR search bar displays `current / total` match counts with Previous/Next navigation and Close (clearing highlights).
- Pure-Dart indexing helper `TerminalOutputSearchIndex` is unit-tested independently of Flutter widgets.

## Copy & Paste

- **Copy** copies the active `TerminalView` selection via `terminal.buffer.getText(selection)` when present, or the current Command Input text otherwise.
- **Paste** reads plain text from the device clipboard (including multiline text) and inserts it into Command Input at the cursor position without auto-executing.

## Key Files

- [terminal_output_search.dart](../lib/features/terminal/domain/terminal_output_search.dart)
- [project_terminal_screen.dart](../lib/features/terminal/presentation/project_terminal_screen.dart)
