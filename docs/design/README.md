# UI/UX Design

This directory contains the UI/UX design decisions and specifications for SSH Manager.

## Product context

The product requirements are maintained separately in [Product Requirements](../idea/README.md). This document set translates those requirements into a consistent visual language, screen specifications, and reusable UI components. It must not redefine product behavior silently.

## Design direction

The proposed direction is **hybrid**:
- General application UI: shadcn-inspired, with clear hierarchy, restrained surfaces, consistent spacing, reusable controls, and minimal decoration.
- Terminal: a specialized workspace inspired by modern terminal products such as Warp, sharing design tokens and accessibility principles with the rest of the app.

This is a proposal, not a final visual approval. The choice between a fully shadcn-inspired interface and the hybrid direction remains open for explicit confirmation.

## Design principles

1. Clarity before decoration.
2. Consistency through shared tokens and documented components, not duplicated styling.
3. Specify functional states: loading, empty, error, disabled, selected, connected, disconnected, and destructive confirmation where relevant.
4. Honest feedback: never show fake SSH success, fake progress, or completion before the underlying operation confirms it.
5. Mobile-first ergonomics: touch targets, safe areas, keyboard behavior, scrolling, and one-handed reach.
6. Accessibility baseline: dynamic text scaling, TalkBack semantics, contrast, reduce-motion support, and RTL layouts.
7. The Terminal is always LTR, including when the app language is Arabic.
8. App theme and Terminal theme are separate settings.

## Documents

- [Design system](design-system.md): tokens, themes, typography, component catalog policy, and interaction states.
- [Screen inventory](screens/README.md): application navigation and screen-by-screen specification index.

## Existing guideline reconciliation

The existing .ai/guidelines/ui-design.md is a reference, not an unquestionable source of truth. Before implementation, review it against these product and design documents.

- Keep truthful operation feedback and the prohibition on fabricated SSH state.
- Re-evaluate fixed timing rules (for example, a universal 800ms button interaction) against native mobile interaction and actual operation latency.
- Re-evaluate web-specific CSS/JavaScript guidance that does not directly apply to Flutter.
- Resolve conflicts in favor of approved product requirements, platform conventions, accessibility, and this design system.

Do not implement screens or introduce UI packages until the relevant design and architecture decisions have been reviewed.