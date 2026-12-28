# Design System

**Status:** Initial design contract; visual values and component APIs are not yet approved.

## 1. Direction

Proposed hybrid direction: shadcn-inspired general app UI and a purpose-built, Warp-inspired Terminal. Both share semantic color, typography, spacing, shape, elevation, and motion tokens where appropriate. The Terminal may use denser layouts and terminal-specific typography, but should not look like an unrelated product.

## 2. Tokens

Define tokens centrally. Screens must consume semantic tokens rather than hard-coded values.

| Group | Required tokens |
|---|---|
| Color | background, surface, elevated surface, foreground, muted foreground, border, primary, secondary, accent, destructive, success, warning, info, focus |
| Typography | display/title/body/label/caption roles, weights, line heights, letter spacing |
| Spacing | consistent base scale for screen padding, sections, component gaps, compact layouts |
| Shape | control, card, dialog, sheet, terminal-surface radii |
| Elevation | surface levels and restrained shadow policy |
| Motion | duration/easing categories and reduced-motion alternatives |
| Sizing | minimum touch target, control heights, icon sizes, content constraints |

Choose exact numeric values together and document them; do not invent them independently per screen.

## 3. Themes

### Application theme
- Light and dark themes.
- Semantic tokens must preserve readable contrast in both.
- App language is independent of system language.
- Arabic layouts use RTL; English layouts use LTR.

### Terminal theme
Terminal appearance is independent from app theme. Built-in choices from product requirements: Dark, Light, Dracula, Nord, and One Dark. Terminal output remains LTR regardless of locale. ANSI colors must remain meaningful and readable.

## 4. Typography

- Use a readable application type scale with semantic roles.
- Terminal output and command input use monospace.
- Users can select the Terminal monospace font and size, use quick zoom, and pinch zoom.
- Support dynamic text scaling in application screens.
- Do not force terminal text to follow Arabic RTL direction.

## 5. Component catalog policy

Document app-level reusable components and meaningful interaction patterns, not every ordinary Flutter widget. Each entry should define purpose, usage, public API/configuration, variants/sizes, visual and interaction states, accessibility and keyboard behavior, relevant loading/empty/error/disabled/destructive behavior, and consuming screens.

Candidate component families to evaluate after screen inventory:
- Buttons and icon buttons.
- Text fields, password fields, and search input.
- Cards and list rows.
- Badges and status indicators.
- Dialogs and confirmation dialogs.
- Bottom sheets, menus, and contextual actions.
- Tabs and segmented controls.
- Empty, loading, and error states.
- Toasts/snackbars and operation feedback.
- Form sections and validation messages.
- Server/project summary components.
- Terminal tab bar, terminal output, command input, and terminal keyboard toolbar.

This is a candidate list, not a commitment to build every item as a custom widget. Prefer native Flutter primitives when a wrapper adds no shared behavior or design value.

## 6. Interaction and feedback

- Define enabled, disabled, pressed, focused, and loading behavior as applicable.
- Destructive actions need clear consequence text and confirmation where product requirements call for it.
- Long-running operations expose truthful progress/status only when the underlying operation provides it.
- SSH connection state reflects the actual SSH engine state.
- Never imply a command ran, completed, or succeeded unless the session reports that outcome.
- Respect Android back behavior, keyboard insets, safe areas, and touch ergonomics.
- Haptic feedback follows the app-level preference.
- Motion must be purposeful and respect Reduce Motion; avoid universal hard-coded timings.

## 7. Terminal-specific design

The Terminal has a project name and connection status in its top bar, independent terminal tabs, output area, persistent command input, multiline input, specified Enter/Shift+Enter behavior, and a custom toolbar for Ctrl/Alt/Esc/Tab/arrows. It supports ANSI colors, text selection, copy/paste, output search, and autocomplete suggestions. Output is transient and never persisted. Terminal themes and monospace preferences are independent from app theme preferences.

Detailed behavior remains in [Product Requirements](../idea/README.md); this document defines presentation and interaction consistency, not a new terminal protocol.

## 8. Review gates

Before implementation: confirm visual direction; approve semantic token names and values; approve component catalog and APIs; specify each screen and its states; reconcile .ai/guidelines/ui-design.md with this design system.