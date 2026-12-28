# ADR-0006: Code Organization & Feature-First Boundaries

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** Stage 1 (applies to all subsequent Phase A stages)
- **Related Decisions / Docs:** [Code Structure](../code-structure.md), [Architecture Overview](../README.md), [ADR-0001](0001-state-management-riverpod.md), [ADR-0002](0002-navigation-go-router.md), [ADR-0003](0003-localization-and-directionality.md)

## Context

SSH Manager will expand across 10+ distinct domains (App Lock, Servers, SSH Keys, SSH Transport, Projects, Templates, Terminal, Tabs, Sessions, Shortcuts, Search, Settings, Backup/Transfer, Diagnostics). Without an explicit folder and dependency convention, presentation widgets risk absorbing SSH/storage logic, and cross-feature coupling grows rapidly.

A conflict also exists between two repository references:
- `docs/architecture/code-structure.md` proposes a **feature-first** structure (`lib/app/`, `lib/core/`, `lib/shared/`, `lib/features/<feature>/`).
- `.agents/skills/flutter-apply-architecture-best-practices/SKILL.md` provides a generic **layer-first** (`lib/data/`, `lib/domain/`, `lib/ui/features/`) template using `ChangeNotifier` and `freezed`.

## Decision

1. **Adopt feature-first organization with shared `app/`, `core/`, and `shared/` directories**, formalizing `docs/architecture/code-structure.md`:
   - `lib/main.dart` — minimal entry point wrapping root app in `ProviderScope`.
   - `lib/l10n/` — ARB files and `gen-l10n` generated `AppLocalizations` (per `ADR-0003`).
   - `lib/app/` — composition root: `app.dart`, `bootstrap/`, `navigation/`, `theme/`, `localization/`, `shell/`.
   - `lib/core/` — cross-feature technical infrastructure. **Only create sub-folders when a stage owns real code** (Stage 1: `preferences/` only; later stages add `errors/`, `logging/`, `security/`, `storage/`, `platform/`).
   - `lib/shared/` — `design_system/tokens/`, `design_system/components/`, and genuinely cross-feature value types. Avoid a dumping-ground `widgets/` directory.
   - `lib/features/<feature>/` — vertical slices containing `domain/`, `data/`, and/or `presentation/` **only when that stage implements real code for that layer**. Do NOT create empty directories, speculative interfaces, or single-line passthrough use cases.
2. **Enforce strict layer & dependency direction rules:**
   - `domain/` — pure Dart only. **Must NEVER import** `package:flutter/...`, `package:material_ui/...`, `package:riverpod/...`, `package:flutter_riverpod/...`, or concrete database/SSH/platform plugins.
   - `data/` — implements `domain/` contracts using storage, secure storage, SSH, or platform APIs. **Must NEVER import** presentation widgets or `riverpod`/`flutter_riverpod`.
   - `presentation/` — screens, feature widgets, and Riverpod notifiers/controllers. **Must NEVER** open SSH sockets, execute SQL, or read secure storage directly.
   - **Cross-feature boundaries:** depend only on narrow `domain/` contracts or `core/`/`shared/` types — never reach into another feature's widgets or internal controller state.
   - **Phase B isolation:** Phase A MUST contain **zero** imports, models, enums, storage schemas, or placeholder folders for the deferred SFTP File Manager.
3. **Explicit Precedence Note:**
   - This ADR + `ADR-0001` (Riverpod without codegen) explicitly **supersede** the generic layer-first (`lib/data/`, `lib/domain/`, `lib/ui/features/`), `ChangeNotifier`, and `freezed` layout examples in `.agents/skills/flutter-apply-architecture-best-practices/SKILL.md`.
   - The underlying principles of that skill (separation of concerns, immutable state, repository isolation, explicit constructor injection, and unit-testable logic) are preserved and enforced.

## Alternatives Considered

- **Layer-first (`lib/data/`, `lib/domain/`, `lib/ui/features/`):** Matches the generic Flutter skill sample, but scatters each SSH Manager feature (e.g., Projects, Terminal, Shortcuts) across three distant top-level trees and increases friction when auditing or removing features.
- **Multi-package Dart/Melos monorepo:** Offers compiler-enforced dependency boundaries across packages, but introduces significant workspace/tooling overhead premature for a single-app initial release. Because `domain/` layers remain pure Dart with explicit constructor injection, extracting packages later (e.g., `ssh_core`) remains straightforward if scale ever demands it.

## Consequences & Trade-offs

- **Positive:**
  - High feature locality and clear responsibility ownership across Stages 1–9.
  - Zero empty scaffolding or unused boilerplate in Stage 1.
  - Easy mirror structure under `test/` (`test/app/`, `test/core/`, `test/shared/`, `test/features/`).
- **Negative / Risks:**
  - Without multi-package compiler enforcement, layer-boundary rules rely on code review and convention (optionally augmented later by custom lints or import tests if violations occur).

## Verification / Implementation Notes

- Verify in Stage 1 that no empty directories exist under `lib/` or `test/`.
- Verify `lib/core/preferences/` remains strictly pure Dart (no `material_ui`, `flutter/widgets`, `shared_preferences`, or `riverpod` imports). Concrete plugin adapters such as `SharedPreferencesAppPreferencesRepository` live under `lib/app/preferences/`, and Riverpod provider wiring lives under `lib/app/bootstrap/`.
- Keep `lib/features/` absent in Stage 1 until Stage 2+ introduces real feature code (Stage 1 shell placeholder views live inside `lib/app/shell/` so no fake feature folders are created prematurely).
