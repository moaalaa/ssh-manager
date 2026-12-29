# ADR-0005: UI Architecture & Design System — Retain `material_ui` + Semantic Tokens

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** Stage 1 (establishes token/theme foundation and reconciles `.ai/guidelines/ui-design.md`)
- **Related Decisions / Docs:** `SSHM-14` *(foundation subset)*, [Design System](../../design/design-system.md), [UI/UX Design](../../design/README.md), [`.ai/guidelines/ui-design.md`](../../../.ai/guidelines/ui-design.md), [ADR-0003](0003-localization-and-directionality.md)

## Context

The Product Owner has approved a **hybrid** visual direction:
- **General application UI:** shadcn-inspired — restrained zinc/slate surfaces, crisp hierarchy, generous spacing over heavy lines, subtle borders reserved for inputs and interactive state.
- **Terminal:** Specialized Warp-inspired workspace sharing core design tokens and accessibility principles, with independent terminal palettes and monospace typography.

Verified repository facts:
- `pubspec.yaml` declares `material_ui: ^1.1.0` (resolved `1.14.0`).
- Inspection of `material_ui`'s package metadata (`pubspec.yaml` / `README.md`) confirms it is **Flutter's official decoupled Material Design library** from `flutter/packages` (replacing the legacy framework-embedded `package:flutter/material.dart` in Flutter 3.47+). It re-exports `package:flutter/widgets.dart`, bundles `GlobalMaterialLocalizations.delegates`, and ships `MaterialUiCompatibilityBridge` if any future third-party package still imports `package:flutter/material.dart`.
- We must avoid prematurely building a speculative component catalog or locking the app into a pre-1.0 third-party shadcn Flutter package without a verified benefit.

## Decision

1. **Retain `material_ui` (`^1.1.0`) as the structural, interaction, accessibility, and localization foundation.**
   - Do **NOT** adopt a third-party shadcn Flutter UI kit (`shadcn_ui`, `shadcn_flutter`, or `forui`) in Stage 1.
   - Retaining `material_ui` preserves native Android TalkBack semantics, Dynamic Text Scaling, automatic Arabic RTL mirroring, predictive back transitions, and full compatibility with `go_router: ^18.2.1`.
   - If a later-stage plugin (e.g., terminal/picker package) still uses legacy `package:flutter/material.dart`, wrap only that subtree with `MaterialUiCompatibilityBridge`.
2. **Achieve the shadcn-inspired visual language via owned semantic `ThemeExtension` tokens + customized `ThemeData` component themes:**
   - Place typed `ThemeExtension` classes under `lib/shared/design_system/tokens/`:
     - **`AppColorTokens`** (Light & Dark zinc/slate palettes, high-contrast foreground/muted pairs, subtle borders, semantic status roles, `focusRing`).
     - **`AppSpacingTokens`** (`4dp` base scale: `xxs: 4`, `xs: 8`, `sm: 12`, `md: 16`, `lg: 24`, `xl: 32`, `screenHorizontal: 16`, `sectionGap: 24`).
     - **`AppRadiusTokens`** (`control: 8`, `card: 12`, `dialog: 16`, `sheet: 16`, `terminalSurface: 10`, `pill: 999`).
     - **`AppSizingTokens`** (`minTouchTarget: 48`, `buttonHeight: 48`, `compactVisualButtonHeight: 32`, `inputHeight: 48`, `iconSm: 16`, `iconMd: 20`, `iconLg: 24`).
     - **`AppMotionTokens`** (hybrid tactile mobile physics: `fast: 150ms`, `normal: 200ms`, `emphasized: 250ms`, `0ms` touch-down press-scale `~0.97`, interruptible spring settle curves, continuous corners, plus a Reduce Motion helper returning `Duration.zero` when `MediaQuery.disableAnimationsOf(context)` is `true`).
     - **`TerminalThemeTokens`** + **`TerminalThemeId`** enhanced enum (`dark`, `light`, `dracula`, `nord`, `one_dark`) defining independent terminal palettes (background, surface, foreground, muted, cursor, selection, 16 ANSI colors) and base monospace font-size tokens, completely decoupled from App Light/Dark mode.
   - Map `AppColorTokens` into `material_ui`'s `ThemeData` (`ColorScheme`, `AppBarTheme`, `NavigationBarThemeData`, `DividerThemeData`, `CardThemeData`, button/input themes) so native Material widgets match the restrained shadcn aesthetic by default.
   - **Confirmed palette direction:** Neutral Zinc/Slate surfaces with Blue accent (exact table below):

     | Token | Light | Dark |
     |---|---|---|
     | `background` | `#FFFFFF` | `#09090B` (zinc-950) |
     | `surface` | `#F4F4F5` (zinc-100) | `#18181B` (zinc-900) |
     | `elevatedSurface` | `#FFFFFF` | `#27272A` (zinc-800) |
     | `foreground` | `#09090B` (zinc-950) | `#FAFAFA` (zinc-50) |
     | `mutedForeground` | `#52525B` (zinc-600, ≥6.8:1) | `#A1A1AA` (zinc-400, ≥5.2:1) |
     | `border` | `#E4E4E7` (zinc-200) | `#27272A` (zinc-800) |
     | `inputBorder` | `#71717A` (zinc-500, ≥3:1) | `#71717A` (zinc-500, ≥3:1) |
     | `primary` / `onPrimary` | `#18181B` / `#FAFAFA` | `#FAFAFA` / `#18181B` |
     | `secondary` / `onSecondary` | `#F4F4F5` / `#18181B` | `#27272A` / `#FAFAFA` |
     | `accent` / `onAccent` | `#2563EB` / `#FAFAFA` (≥4.9:1) | `#3B82F6` / `#09090B` (≥5.4:1) |
     | `destructive` / `onDestructive` | `#DC2626` / `#FAFAFA` (≥4.6:1) | `#DC2626` / `#FAFAFA` (≥4.6:1) |
     | `success` | `#16A34A` | `#22C55E` |
     | `warning` | `#D97706` | `#F59E0B` |
     | `info` | `#0284C7` | `#38BDF8` |
     | `focusRing` | `#2563EB` | `#60A5FA` |

     *(Verify exact WCAG contrast ratios for paired foreground/background/border combinations in Stage 1 tests/review, especially `mutedForeground` on `surface` and `inputBorder` ≥ 3:1.)*
   - **Easy Theme-Changeability Architecture (Runtime & Code-Level):**
     - **Single source of truth:** Build `ThemeData` through a pure factory `AppTheme.fromTokens(AppColorTokens colors, ...)` so replacing the app palette or adding new app theme presets later touches **only** `lib/shared/design_system/tokens/app_color_tokens.dart` with zero screen or component refactors.
     - **Context token accessors:** Expose concise `BuildContext` extensions (`context.colors`, `context.spacing`, `context.radii`, `context.sizing`, `context.motion`) in `lib/shared/design_system/tokens/design_system_context.dart`.
     - **Zero hard-coded colors rule:** Screens, shell views, and reusable components MUST NOT contain raw `Color(0x...)` literals or `Colors.*` references (outside `lib/shared/design_system/tokens/`).
     - **Instant switching anytime:** `AppThemePreference` (`system`, `light`, `dark`) and `TerminalThemeId` update reactively via `appPreferencesControllerProvider` with zero app restart and persist immediately via `shared_preferences`. Expose a **quick 1-tap Light/Dark toggle in the App Shell top bar** (in addition to full `System / Light / Dark` + 5-preset Terminal Theme selectors in `/settings`).
   - **Approved Brand Mark & Android Adaptive Icon — Concept B ("Pure Prompt"):**
     - Geometric white (`#FAFAFA`) terminal chevron `>` paired with a crisp electric-blue (`#3B82F6`) rectangular underscore `_` on a solid matte Zinc-950 (`#09090B`) background.
     - In Android Adaptive Icons (delivered in Stage 1), omit the faint inner `#27272A` squircle on the foreground layer (since Android launchers supply circle/squircle/rounded-square masks automatically), keeping `>_` centered inside the inner 66% safe zone.
     - Provide `ic_launcher_background.xml`, `ic_launcher_foreground.xml`, `ic_launcher_monochrome.xml` (1-color themed/notification-ready mark), `mipmap-anydpi-v26/ic_launcher.xml` & `ic_launcher_round.xml`, crisp fallback mipmap PNGs, and a master SVG asset (`assets/branding/app_logo.svg`) for branding/docs.
3. **Minimal Reusable Component Policy:**
   - Do **NOT** build a speculative component library in Stage 1.
   - Only build the **4 primitives directly required by the Stage 1 App Shell**:
     - `AppButton`
     - `AppSurfaceCard`
     - `AppEmptyState`
     - `LtrBoundary`
   - Defer text/password/search inputs, badges, status pills, dialogs, bottom sheets, segmented controls, server/project cards, and all terminal widgets to the stages whose screens actually require them (Stages 2–7).
4. **Explicit Reconciliation of `.ai/guidelines/ui-design.md` with `docs/design/` (Hybrid Approach — Approved):**
   - **Keep:**
     - `48dp` minimum Android touch target and default button height.
     - Asymmetric button padding (`12dp` top/bottom, `24dp` horizontal, `16dp` on icon side; border width subtracted from padding so bordered and filled buttons match height at `48dp`).
     - Spacing (`24dp` section gap) and subtle background surface shift preferred over heavy divider lines; dividers at `6–8%` opacity, max one divider per level, horizontal lines only in tables.
     - Inputs retain a visible border with ≥ 3:1 contrast; strong colored borders reserved for focus / selected / error states.
     - **Tactile physical feel:** `0ms` touch-down feedback (press-scale `~0.97`), interruptible spring physics, and continuous/squircle corners where supported.
     - **Truthful SSH/remote operation feedback (§4.2):** never fake completion, progress percentages, or optimistic remote state.
   - **Adapt / Supersede:**
     - Drop web-only CSS/JS guidance (Tailwind, Framer Motion, desktop cursor-hover "Magnetic Button" in §3.3).
     - Replace universal `800ms` button press animation (§3.1) with snappy mobile durations (`150–250ms`) and honor Android Reduce Motion (`MediaQuery.disableAnimationsOf(context)`).
     - Explicitly prohibit "Cheating progress bar" (§4.1) on any SSH, transfer, backup, or network operation.

## Alternatives Considered

- **`shadcn_ui` (`^0.61.2`):** Rich component catalog ported from shadcn/ui, but pre-1.0 with a parallel app/theme layer (`ShadApp`) that complicates integration with decoupled `material_ui`, Arabic RTL, and native Android accessibility semantics.
- **`shadcn_flutter` (`^0.0.55`):** Built purely on `widgets.dart` with optional interop, but `0.0.x` API churn is high for a long-lived security-sensitive app and duplicates mature accessibility/localization infrastructure already in `material_ui`.
- **`forui` (`^0.28.1`):** Strongest third-party runner-up — minimalist shadcn aesthetic, platform-agnostic. Still pre-1.0 (`0.28.x`, tightly pinned to Flutter `3.50.0+`), adds an extra dependency layer, and requires manual TalkBack/Arabic RTL audits for custom controls without offering clear benefits over owned tokens on `material_ui` for SSH Manager's focused screen set.

## Consequences & Trade-offs

- **Positive:**
  - Full control over visual tokens, theme mapping, and component APIs with zero pre-1.0 UI kit lock-in.
  - First-class Android accessibility (TalkBack, Dynamic Text Scaling), Arabic RTL mirroring, and `go_router` compatibility via official `material_ui`.
  - Clean separation between App theme (Light/Dark) and independent Terminal themes (`Dark`, `Light`, `Dracula`, `Nord`, `One Dark`).
  - Zero wasted effort building unused component wrappers in Stage 1.
- **Negative / Risks:**
  - Slightly more upfront styling work per new component when added in Stages 2–7 compared to pulling pre-styled widgets from a third-party kit.
  - Token contrast values must be audited explicitly for both Light and Dark modes (automated contrast checks recommended in Stage 1 tests).

## Verification / Implementation Notes

- Unit-test `AppColorTokens`/`TerminalThemeTokens` (`copyWith`, `lerp`, `TerminalThemeId.fromValue`, Light/Dark distinctness, all 5 built-in terminal themes present, and WCAG contrast sanity checks).
- Unit-test `AppMotionTokens` Reduce Motion helper returns `Duration.zero` when animations are disabled.
- Widget-test `AppButton` minimum `48dp` tap target, asymmetric padding, icon-side padding, and bordered vs filled height parity.
- Keep `material_ui` imports consistent across `lib/` and `test/` (`package:material_ui/material_ui.dart`, not `package:flutter/material.dart`).
