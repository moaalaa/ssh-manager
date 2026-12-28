# ADR-0001: State Management — Riverpod (Without Code Generation)

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** Stage 1 (applies to all subsequent Phase A stages)
- **Related Decisions / Docs:** `SSHM-01`, [Product Requirements](../../idea/README.md), [Code Structure](../code-structure.md), [ADR-0002](0002-navigation-go-router.md), [ADR-0006](0006-code-organization-and-boundaries.md)

## Context

SSH Manager is a local-first Flutter Android application that will manage multiple concurrent interactive SSH/PTY sessions across Servers and Projects, reactive UI state (connection statuses, active session registry, filters, localization, theme preferences), and security-sensitive local storage.

Business logic, repositories, services, and future SSH transport/session implementations must remain independently understandable and unit-testable without requiring Flutter widget pumping or coupling to a state-management library.

Verified project toolchain baseline:
- Flutter SDK `3.50.3` (stable)
- Dart SDK `3.14.3` (`pubspec.yaml`: `sdk: ^3.14.3`)

## Decision

1. **Adopt `flutter_riverpod: ^3.5.0`** (compatible with Dart `>=3.12` / project Dart `3.14.3`) for application state coordination and dependency management.
2. **Do not use code generation** (`riverpod_generator`, `riverpod_annotation`, `build_runner`) unless a concrete future requirement demonstrates a measurable benefit that justifies build-runner overhead.
3. **Use idiomatic Riverpod 3.x APIs only:**
   - `Provider` for immutable configuration, dependency wiring, and derived values.
   - `Notifier` / `NotifierProvider` for synchronous mutable application/UI state.
   - `AsyncNotifier` / `AsyncNotifierProvider` for asynchronous state and mutations.
   - `FutureProvider` / `StreamProvider` for read-only async values and event streams.
   - `.family` modifiers for parameterized state (e.g., by server ID, project ID, or session ID).
   - **Do NOT use legacy Riverpod 2 APIs** (`StateProvider`, `StateNotifier`, `StateNotifierProvider`, `ChangeNotifierProvider`).
4. **Enforce strict decoupling from domain and infrastructure:**
   - Domain models, rules, value objects, repository interfaces, data adapters, services, local storage implementations, and all future SSH/PTY/session logic MUST be plain Dart classes injected via explicit constructors.
   - None of those layers may import `package:riverpod/...` or `package:flutter_riverpod/...`.
   - Riverpod lives exclusively in the composition root (`lib/app/`), presentation controllers/notifiers, and widgets (`ConsumerWidget` / `ConsumerStatefulWidget`).
5. **Follow Riverpod 3.x runtime correctness rules:**
   - Immutable state classes exposed by providers/notifiers MUST implement value equality (`operator ==` and `hashCode`), because Riverpod 3 uses `==` rather than `identical` to decide whether listeners rebuild.
   - Inside async notifier methods, check `if (!ref.mounted) return;` after every `await` gap before reading `ref` or updating `state`.

## Alternatives Considered

- **`ChangeNotifier` + `Provider` / `get_it`:** Built-in to Flutter (`flutter-apply-architecture-best-practices` generic sample uses this), but splits dependency injection (`get_it` service locator) from reactive state, encourages mutable global singletons, and provides weaker lifecycle/override ergonomics for multi-session reactive graphs and test isolation.
- **`flutter_bloc` / `Cubit`:** Explicit event/state transitions and strong testing tools, but adds heavier boilerplate for simple derived/composed dependency graphs across servers, projects, preferences, and concurrent sessions.
- **Riverpod with `riverpod_generator`:** Reduces minor provider-declaration boilerplate, but introduces `build_runner`, generated `.g.dart` churn, and slower edit/test loops without solving a concrete problem in Stage 1.

## Consequences & Trade-offs

- **Positive:**
  - Compile-safe dependency wiring without a global service locator.
  - First-class test overrides via `ProviderContainer.test` (unit tests) and `ProviderScope(overrides: [...])` (widget tests).
  - Pure-Dart domain, storage, and SSH layers remain portable and testable without Riverpod.
  - Zero `build_runner` overhead in Stage 1.
- **Negative / Risks:**
  - Team/agent discipline is required to avoid leaking `ref` into services/repositories or accidentally importing legacy Riverpod APIs (`package:flutter_riverpod/legacy.dart`).
  - Immutable state classes must manually maintain `==` and `hashCode` (until/unless a concrete future need justifies a generator).

## Verification / Implementation Notes

- Wrap the root widget in `ProviderScope` inside `lib/main.dart` / `lib/app/bootstrap/`.
- Override repository providers cleanly in `test/helpers/test_app.dart` and unit tests using `ProviderContainer.test`.
- Review imports during PR/stage checks to verify `domain/` and `data/` layers contain zero `riverpod` imports.
