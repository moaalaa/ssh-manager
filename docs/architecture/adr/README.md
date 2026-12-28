# Architecture Decision Records (ADRs)

This directory records durable technical decisions for **SSH Manager**, following the ADR requirement in [`docs/workflow.md`](../../workflow.md) (context, decision, alternatives considered, consequences, and status).

## ADR Lifecycle Statuses

- **Proposed** — Recommendation drafted from technical evidence and product requirements; awaiting Product Owner approval.
- **Approved** — Explicitly accepted by the Product Owner. Do not reopen without a concrete technical issue.
- **Superseded** — Replaced by a newer ADR (linked in the record).

## Stage 1 Foundation ADRs (All Approved)

| ID | Title | Status | Scope | Related Stage 0 ID |
|---|---|---|---|---|
| [ADR-0001](0001-state-management-riverpod.md) | State Management — Riverpod (without code generation) | **Approved** | Stage 1+ | `SSHM-01` |
| [ADR-0002](0002-navigation-go-router.md) | Navigation — `go_router` (3-tab shell) & Terminal Tab Boundary | **Approved** | Stage 1+ | `SSHM-02` |
| [ADR-0003](0003-localization-and-directionality.md) | Localization & Directionality — Flutter `gen-l10n` + ARB & `LtrBoundary` | **Approved** | Stage 1+ | *(Added post-Stage 0)* |
| [ADR-0004](0004-minimum-android-sdk.md) | Minimum Android SDK — API 29 (Android 10) & Package ID `com.mix_code.ssh_manager` | **Approved** | Stage 1+ | `SSHM-16` |
| [ADR-0005](0005-ui-architecture-and-design-system.md) | UI Architecture & Design System — Retain `material_ui`, Zinc/Slate + Blue Tokens & Hybrid Motion | **Approved** | Stage 1+ | `SSHM-14` *(foundation)* |
| [ADR-0006](0006-code-organization-and-boundaries.md) | Code Organization & Feature-First Boundaries | **Approved** | Stage 1+ | *(Formalizes `code-structure.md`)* |
| [ADR-0007](0007-preferences-boundary-and-testing-foundation.md) | Stage 1 Preferences Persistence (`shared_preferences`) & Testing Foundation | **Approved** | Stage 1 | *(Non-secret UI prefs; `v0.1.0` confirmed)* |

## Stage 2–8 Architecture ADRs (All Approved — Implement Only in Owning Stages)

Do **NOT** add any packages, permissions, or code from `ADR-0008`–`ADR-0012` during Stage 1.

| ID | Title | Status | Owning Stage(s) | Related Stage 0 ID(s) |
|---|---|---|---|---|
| [ADR-0008](0008-local-database-drift.md) | Local Relational Database — Drift | **Approved** | Stage 2+ | `SSHM-03` |
| [ADR-0009](0009-security-storage-app-lock-and-backup-crypto.md) | Secure Storage, App Lock & Backup Cryptography | **Approved** | Stage 2 & Stage 8 | `SSHM-04`, `SSHM-08`, `SSHM-12` |
| [ADR-0010](0010-ssh-engine-and-config-import.md) | SSH Transport Engine (`dartssh2`) & OpenSSH Config Import Policy | **Approved** | Stage 3 | `SSHM-05`, `SSHM-13` |
| [ADR-0011](0011-terminal-renderer-limits-and-command-history.md) | Terminal Emulator (`xterm3`), Resource Limits & Command History Policy | **Approved** | Stages 5–7 | `SSHM-06`, `SSHM-09`, `SSHM-10`, `SSHM-11` |
| [ADR-0012](0012-background-sessions-notifications-haptics-and-screen-specs.md) | Background Sessions (`specialUse` FGS), Notifications, Haptics & Screen Spec Order | **Approved** | Stages 6–8 | `SSHM-07`, `SSHM-17`, `SSHM-15` |

## Remaining Stage-Specific Follow-Ups

- **Stage 6 kickoff spike:** Choose between `flutter_foreground_task` (`^10.x`) vs a thin native Kotlin Foreground Service (`specialUse` type) inside [ADR-0012](0012-background-sessions-notifications-haptics-and-screen-specs.md).
- **Stage 9 profiling:** Validate/tune initial defaults (max `5` active sessions, `5,000` scrollback lines/tab) against real device memory/battery measurements ([ADR-0011](0011-terminal-renderer-limits-and-command-history.md)).
