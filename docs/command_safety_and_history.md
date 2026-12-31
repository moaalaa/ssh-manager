# Dangerous Command Safety, Command History & Haptics

**Version added:** `v0.1.0` (Stage 7)

## Dangerous Command Protection (`§5.14`)

- Controlled by `CommandRiskLevel` preference (`off`, `high_only`, `standard`, `strict`; default `standard`).
- **Warning and confirmation only** — never silently blocks commands and introduces no Production Mode or Server Group rules.
- Dialog always displays the target **Server name**, **Project name**, matched pattern label, and command preview.
- High-risk patterns (`rm -rf /`, `mkfs`, `dd of=/dev/`, `shutdown`/`reboot`, `chmod -R 777 /`, `DROP`/`TRUNCATE SQL`, `php artisan migrate:fresh`, `git reset --hard`, `git push --force`) require an explicit acknowledgement checkbox before enabling **Run Command**.

## Project Command History (`SSHM-11`, `ADR-0011`)

- Local, **Project-level**, **persisted** in Drift schema v5 (`ProjectCommandHistoryEntries`) and shared across all Terminal Tabs of one Project.
- Strictly separate from transient Terminal Output and **excluded from Project duplication**.
- Capped at **500 entries per Project** (FIFO trim) with consecutive duplicate suppression.
- **Insert-only:** tapping an entry inserts it into Command Input for review; never auto-executes.
- **Best-effort secret skipping:** `CommandHistoryPolicy.shouldRecord` skips blank input, active remote password/passphrase prompts (`TerminalSessionController.isAwaitingSecretInput`), and obvious inline secret assignments (`PASSWORD=`, `MYSQL_PWD=`, `--password=`, etc.).

## Haptics (`ADR-0012`)

- Controlled by the app-level **Haptic Feedback** toggle (`hapticsEnabled`, default `true`).
- Uses Flutter's built-in `HapticFeedback` via `AppHaptics` on agreed events: selecting a shortcut, executing a command, switching tabs, and connecting/disconnecting.

## Key Files

- [command_risk_level.dart](../lib/core/preferences/command_risk_level.dart)
- [command_safety_classifier.dart](../lib/features/terminal/domain/command_safety_classifier.dart)
- [command_history.dart](../lib/features/terminal/domain/command_history.dart)
- [drift_command_history_repository.dart](../lib/features/terminal/data/drift_command_history_repository.dart)
- [app_haptics.dart](../lib/core/feedback/app_haptics.dart)
