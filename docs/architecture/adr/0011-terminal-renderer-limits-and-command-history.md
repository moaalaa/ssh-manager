# ADR-0011: Terminal Emulator, Resource Limits & Command History Policy

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** **Stages 5–7** *(do NOT add `xterm3` or terminal widgets in Stage 1)*
- **Related Decisions / Docs:** `SSHM-06`, `SSHM-09`, `SSHM-10`, `SSHM-11`, [Product Requirements §5, §14, §15.3](../../idea/README.md), [ADR-0002](0002-navigation-go-router.md), [ADR-0010](0010-ssh-engine-and-config-import.md)

## Context

The Terminal is a central product workspace inspired by Warp, requiring:
- Real interactive SSH PTY shell supporting full-screen TUI apps (`vim`, `nano`, `htop`, `mysql`, `php artisan tinker`), ANSI colors, alternate screen buffer, mouse tracking, touch selection, copy/paste, and resize.
- Independent sessions across multiple tabs/projects with a configurable concurrency cap and memory-only bounded output buffer.
- Clear resolution of `SSHM-11`, where Stage 0 questioned command history persistence even though `docs/idea/README.md` §15.3 already specifies Project-level persistent insert-only command history.

## Decision

### 1. Terminal Emulator & Renderer (`SSHM-06` — Stage 5)
- Adopt **`xterm3` (`^6.4.0` range, verified at Stage 5 start)** behind our own `TerminalSession` domain contract (independent of Flutter widgets and `dartssh2`).
- Leverage `xterm3`'s headless emulation core for widget-free unit testing and its 60fps `TerminalView` for rendering.
- Keep security-hardened defaults: disable automatic OSC 52 clipboard reads without explicit user consent, and gate `allowRemoteResize` deliberately.
- Wrap the entire Terminal workspace in `LtrBoundary` ([ADR-0003](0003-localization-and-directionality.md)) so output and input remain strictly LTR under Arabic locale.

### 2. Concurrent Active Sessions Limit (`SSHM-09` — Stage 6)
- **Initial testing default:** max **`5` active SSH sessions**.
- **Configurable range:** **`1–15`**.
- **Hard product rule:** When the limit is reached, block opening a new session and prompt the user to close an existing session manually — **never auto-disconnect** an existing session.
- Revisit/tune defaults against measured memory/battery evidence in Stage 9 profiling.

### 3. Terminal Output Memory Cap (`SSHM-10` — Stage 5)
- **Buffer unit:** **scrollback lines** (`maxLines` in `xterm3` core — not persisted bytes).
- **Initial testing default:** **`5,000` lines per tab**.
- **Configurable range:** **`1,000–25,000` lines per tab**.
- **Transient-only rule:** Output lives strictly in memory; oldest lines are discarded first when exceeded. Never persisted to Drift or disk.
- Revisit/tune defaults against Stage 9 memory profiling under sustained output and multiple tabs.

### 4. Command History Policy (`SSHM-11` — Stage 7, Reconciled with `docs/idea/README.md` §15.3)
- Local, **Project-level**, **persisted** across app restarts (in Drift, Stage 7/Stage 2+ schema), and **shared across all Terminal Tabs of that Project** until cleared by the user.
- **Insert-only:** Selecting a historical command inserts it into Command Input for review; it never executes automatically.
- **Excluded from Project duplication** (per product requirements §3.5).
- **Retention & privacy:** Cap at **`500` entries per Project** (FIFO trim + consecutive duplicate suppression). Never record **no-echo / password / passphrase prompt input** (detect echo-off or secret prompt state).

## Alternatives Considered

- **Custom terminal emulator from scratch:** Extremely high effort and bug risk around VT/xterm escape sequences, alternate screen buffers, and TUI compatibility (`vim`, `htop`).
- **Byte-based output cap instead of scrollback lines:** Harder to map directly to `xterm3`'s native line-based `maxLines` model and less intuitive for users.
- **Higher initial defaults (10 sessions / 10,000 lines):** Higher baseline RAM risk on constrained Android devices before Stage 9 profiling justifies raising them.

## Consequences & Trade-offs

- **Positive:**
  - Mature VT/ANSI/TUI support and headless testability via `xterm3`.
  - Conservative, honest initial defaults tuned empirically during Stage 9 rather than guessed blindly.
  - Eliminates the Stage 0 `SSHM-11` contradiction with `docs/idea/README.md` §15.3 while protecting password prompts from leaking into history.
- **Negative / Risks:**
  - Verify `xterm3`'s compatibility with `material_ui` (`MaterialUiCompatibilityBridge` if `xterm3` still imports `package:flutter/material.dart`) during Stage 5.
  - Detecting remote no-echo/password prompts accurately over raw PTY streams is best-effort on certain servers; document limitations truthfully in Stage 7 feature docs.

## Verification / Implementation Notes

- **Do NOT add `xterm3` in Stage 1.** (Stage 1 defines only the 5 `TerminalThemeTokens` palettes and `LtrBoundary`.)
- Profile memory with 5 concurrent tabs at 5,000 scrollback lines each during Stage 9.
