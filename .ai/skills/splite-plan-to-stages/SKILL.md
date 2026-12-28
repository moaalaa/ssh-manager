---
name: splite-plan-to-stages
description: Use when splitting an implementation plan or feature spec into gated, approval-driven stage files (with a README tracker, read-only Stage 0 audit, isolated reserved tracks for unbuilt dependencies, and explicit user acceptance before advancing).
---

# Split Plan to Stages

Break a large implementation plan or feature specification into strictly gated, single-stage markdown files under `plans/<feature>_stages/`, perform a read-only **Stage 0** audit immediately, and pause for explicit user acceptance before every transition.

## Stage-Gate Iron Rules

1. **Strictly one stage at a time.** Never batch multiple stages in one turn.
2. **Explicit user acceptance before advancing.** Do **not** begin Stage `N+1` until Stage `N` has `User Accepted: Yes` recorded in **both** `README.md` and the stage file.
3. **Stage 0 is strictly read-only.** Do **not** write Dart/Flutter code, local storage/schema migrations, tests, `pubspec.yaml`/config changes, or `docs/` edits during Stage 0. Stage 0 and all of its open decisions must be explicitly accepted before Stage 1 begins.
4. **Isolate unbuilt dependencies into a Reserved track.** If part of the plan depends on modules, services, or storage layers that do not exist yet (for example, an SFTP browser or jump-host feature before the underlying transport/session module is built), split it into a separate **Phase B (Reserved — Blocked)** track with a mandatory **Entry Gate**. The active phase (Phase A) must have **zero** references to the reserved track's models, storage schemas, services, widgets, or enums.
5. **Every implementation stage ships complete.** Stages 1–N must include Flutter/Dart tests (`flutter test` — unit and/or widget tests using fakes/mocks for external dependencies), formatting & static analysis (`dart format` and `flutter analyze`), and updated feature docs (`docs/<feature>.md` per `.ai/guidelines/feature_docs.md`), then **stop** for user acceptance.

## Directory & File Layout

Create `plans/<feature>_stages/` containing:

```text
plans/<feature>_stages/
├── README.md                          # Source metadata, Stage-Gate Rules, tracker table(s), reuse boundaries
├── stage-00-<audit-slug>.md           # Read-only codebase audit (completed immediately, pending acceptance)
├── stage-01-<slug>.md                 # Active Phase A stages (Status: Pending, User Accepted: No)
├── ...
├── stage-0N-<qa-acceptance-slug>.md   # Final Phase A QA, performance & sign-off
├── stage-<p>0-<audit-slug>.md         # Optional Phase B reserved stages (only if unbuilt deps exist)
└── ...
```

### `README.md` Required Sections

1. **Header metadata:** Source spec link, reference docs audited, dependencies, and execution split (if applicable).
2. **Stage-Gate Rules:** Restate the 5 iron rules above.
3. **Phase A Stage Tracker (Active):** Markdown table with columns `Stage | File | Status | User Accepted`.
   - `Stage 0` starts as `Completed (Pending User Acceptance)` | `No`.
   - `Stage 1`..`Stage N` start as `Pending` | `No`.
4. **Phase B Stage Tracker (Reserved — Optional):** Only when unbuilt dependencies exist. Place a **Mandatory Entry Gate** blockquote above the table. Every row starts as `Reserved (Blocked — Waiting for <Prerequisites>)` | `No`.
5. **Architecture & Reuse Boundaries:** Two concise lists:
   - What the feature **preserves and reuses** (existing models, enums, services, repositories, state controllers/notifiers, shared widgets, themes, packages).
   - What the feature **owns** (new storage schemas/keys, models, services/repositories, state controllers, screens/widgets, and optional pluggable extension slots).

## Stage 0 Read-Only Audit Checklist (`stage-00-<audit-slug>.md`)

Before writing Stage 0, **inspect the actual codebase and docs** — never guess file paths, schemas, enums, or installed packages. Include:

1. **Header:** `- **Status:** Completed (Pending User Acceptance)` and `- **User Accepted:** No`.
2. **Objective & Dependencies.**
3. **Existing Implementation Status (Critical Findings):** What already exists vs. what is missing (including missing `pubspec.yaml` packages, unused/legacy storage fields, platform permissions, or unbuilt dependent modules).
4. **Verified Reusable Widgets, Services & Persistence Assets:** Table of real verified file paths and their reusable contracts.
5. **Spec-to-Code Inventory Mapping:** Table mapping every spec section/feature to models/storage schemas, reusable services/widgets, module dependencies, and gaps/discrepancies.
6. **Exact Implementation Gap List:** Mapped cleanly to Stages `1`–`N` (and Phase B reserved stages if applicable).
7. **Proposed Enum & Schema Freeze:** List new Dart 3 enhanced enums and models/storage schemas following `.ai/guidelines/database_conventions.md`:
   - Dart 3 enhanced enums with explicit, stable string `value` (never persist `.index`)
   - Immutable Dart models (`const` constructors where possible, `final` fields, `copyWith`, `fromJson`/`toJson`)
   - Versioned, backwards-compatible local storage schemas/migrations
   - Secrets (SSH passwords, private keys, passphrases, auth tokens) stored in platform secure storage only — never plain SQLite, JSON, or SharedPreferences
   - Zero coupling to unbuilt/reserved tracks
8. **Open Decisions Table (`<CODE>-01` .. `<CODE>-NN`):** Columns `ID | Topic | Finding / Question | Recommendation | Confirmed?` (all `No` until the user replies).
9. **Out of Scope:** Explicitly list Dart/Flutter code, storage migrations, `pubspec.yaml` changes, tests, `docs/` edits, and reserved tracks.
10. **Verification & Exit Criteria:** Checklist with all audit items `[x]` and the final item `[ ] User confirms/accepts Stage 0 and open decisions <CODE>-01–<CODE>-NN`.

## Implementation Stage File Template (`stage-01` .. `stage-0N`)

```md
# Stage N — <Stage Title>

- **Status:** Pending
- **User Accepted:** No

## Objective
One concise paragraph describing what this stage delivers.

## Dependencies
- Stage N-1 accepted (`User Accepted: Yes`).
- Any external prerequisite module(s).

## Scope & Deliverables
Concrete bullet list or table of files, storage schemas/keys, models, enums, services/repositories, state controllers, or UI screens/widgets in scope.

## Out of Scope
Explicit boundaries belonging to later stages or reserved tracks.

## Verification & Tests
- Unit tests to add/update (`test/..._test.dart`).
- Widget / feature / integration tests to add/update (`test/..._test.dart`, `integration_test/..._test.dart`).
- `flutter test` passes with zero regressions.
- `dart format` and `flutter analyze` pass with zero issues.
- `docs/<feature>.md` updated (`Version added: vX.Y.Z` from `pubspec.yaml` or `Changed in vX.Y.Z:`).

## Exit Criteria
- All Stage N tests and static checks pass with zero regressions.
- User reviews and replies `Accepted` / `Yes`.
```

For **Reserved (Phase B)** stage files, add a `> **MANDATORY ENTRY GATE:**` blockquote right under the Status header listing every required prerequisite before that stage may begin.

## Stage Execution & Acceptance Loop

Use these exact status transitions:

```text
Pending → In Progress → Completed (Pending User Acceptance) → Accepted
```

1. **On split request:** Create `README.md`, `stage-00-*.md` (`Completed (Pending User Acceptance)` / `No`), all active `stage-01..0N-*.md` (`Pending` / `No`), and any reserved `stage-<p>0..-*.md` (`Reserved (Blocked — ...)` / `No`). Summarize Stage 0 findings + open decisions and **stop**.
2. **When user approves Stage N (and any open decisions):**
   - Update Stage N in **both** `README.md` and `stage-0N-*.md` to `Status: Accepted` and `User Accepted: Yes` (and mark confirmed decisions `Yes`).
   - Only then begin Stage `N+1` (mark `In Progress` in both files).
3. **When Stage N+1 implementation finishes:**
   - Run targeted `flutter test` (then full `flutter test`), `dart format`, `flutter analyze`, and update `docs/<feature>.md`.
   - Set Stage N+1 to `Completed (Pending User Acceptance)` and `User Accepted: No` in **both** `README.md` and the stage file.
   - Report exact results and **stop** for user approval.

## Red Flags / Anti-Patterns

- Auto-starting Stage 1 immediately after creating Stage 0.
- Executing two or more stages in one turn without approval in between.
- Guessing codebase paths, packages, or existing behavior instead of auditing real files in Stage 0.
- Referencing unbuilt/reserved modules (models, storage schemas, enums, services, widgets) inside active Phase A stages.
- Updating status or `User Accepted` in the stage file without updating `README.md` (or vice versa).
- Skipping Flutter/Dart tests, `dart format`/`flutter analyze`, or `docs/<feature>.md` updates before marking a stage completed.
