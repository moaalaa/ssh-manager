# Project Workflow

This document defines how SSH Manager work moves from product decisions to implementation.

## 1. Source of truth

- docs/idea/README.md: approved product requirements and behavior.
- docs/design/: visual direction, design tokens, component catalog, and screen specifications.
- docs/architecture/: code boundaries and technical decisions.
- .ai/guidelines/: AI collaboration and implementation guidance; keep consistent with the documents above.

If documents conflict, do not silently choose one. Identify the conflict and agree on the correction.

## 2. Work sequence

```text
Product requirements
        ↓
Screen inventory
        ↓
Screen-by-screen specifications
        ↓
Design tokens and component catalog
        ↓
Architecture and technology decisions
        ↓
Implementation plan
        ↓
Feature implementation and tests
        ↓
Review and documentation update
```

Design-system exploration can happen alongside screen specifications, but reusable components should be justified by actual screen needs.

## 3. Decision gates

Before implementation starts, review and approve:
1. Overall visual direction, including the Terminal's specialized treatment.
2. Screen inventory and navigation.
3. Screen specifications and interaction states.
4. Design tokens and component catalog.
5. Feature boundaries and dependency direction.
6. State management, navigation, persistence, secure storage, SSH, and terminal technology.
7. Test strategy and acceptance criteria.

Record durable technical choices as ADRs stating context, decision, alternatives, consequences, and status.

## 4. How we collaborate

- Work in small, reviewable steps.
- Ask one focused question only when a real unresolved decision blocks progress.
- Do not reopen decisions already recorded in product requirements.
- Distinguish confirmed decisions from proposals and open questions.
- Explain architectural boundaries practically: who owns a responsibility, what it may depend on, and what it must not do.
- Do not introduce a package or abstraction without explaining the problem it solves.
- Do not start implementation while the relevant design and architecture gate is open.
- The repository owner applies production code changes. Do not modify application source files unless explicitly asked.
- When asked to modify code, keep the change within scope and report exactly what changed and how it was verified.

## 5. Definition of ready for a screen

A screen is ready when its purpose, navigation, layout, components, data ownership, actions, validation, states, accessibility/localization behavior, and acceptance tests are documented.

## 6. Definition of done for a feature

- Documented behavior is implemented.
- Loading, empty, error, and success states are handled where applicable.
- Accessibility and localization requirements are respected.
- Relevant unit, widget, and integration tests pass.
- No secrets or sensitive command data leak into logs or readable exports.
- Documentation reflects actual implementation.
- The change is reviewed before being considered complete.