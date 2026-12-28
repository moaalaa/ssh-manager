# ADR-0002: Navigation — `go_router` & Terminal Tab Boundary

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** Stage 1 (applies to all subsequent Phase A stages)
- **Related Decisions / Docs:** `SSHM-02`, [Product Requirements](../../idea/README.md), [Screen Inventory](../../design/screens/README.md), [ADR-0001](0001-state-management-riverpod.md)

## Context

SSH Manager's primary user flow is:

`Servers → Projects → Project Terminal`

In addition, the application needs:
- Top-level navigation across primary workspaces (`Servers`, `Sessions`, `Settings`).
- Direct jump navigation from **Active Sessions** (Stage 6) and **Global Search** (Stage 8) to a specific Server, Project, or active Terminal Tab.
- Future route-level redirect gating for mandatory **App Lock** (Stage 2) and optional first-run **Onboarding** (Stage 8).
- Multiple independent **Terminal Tabs** per Project with live SSH/PTY sessions that MUST persist in memory when the user switches tabs or navigates away from the Terminal screen.

Verified package compatibility:
- `go_router: ^18.2.1` (requires Flutter `>=3.44.0` / Dart `>=3.12`; supports Flutter's decoupled `material_ui` package).
- Project baseline: Flutter `3.50.3` / Dart `3.14.3` / `material_ui: ^1.1.0` (resolved `1.14.0`).

## Decision

1. **Adopt `go_router: ^18.2.1`** wired into `MaterialApp.router(routerConfig: ...)`.
2. **Provide a single stable `GoRouter` instance via Riverpod (`Provider<GoRouter>`):**
   - Never instantiate `GoRouter(...)` inside a widget's `build` method.
   - Future dynamic redirect triggers (such as Stage 2 App Lock state or Stage 8 onboarding completion) MUST use `refreshListenable` (or equivalent listener bridge) rather than rebuilding the `Provider<GoRouter>` instance, so back-stack history and route state are preserved.
3. **Application-level route structure owned by `go_router`:**
   - Persistent top-level shell via `StatefulShellRoute.indexedStack` with three confirmed branches (`NavigationBar`):
     - `/servers` (initial location — main entry point per product requirements)
     - `/sessions` (Active Sessions placeholder shell in Stage 1; full registry in Stage 6)
     - `/settings` (Settings shell with working Stage 1 language/theme switching; full settings in Stage 8)
   - Full-screen pushed routes on `rootNavigatorKey` (outside the bottom navigation shell) reserved for subsequent stages:
     - `/servers/:serverId/projects` (Stage 4)
     - `/servers/:serverId/projects/:projectId/terminal` (Stage 5; optional `?tabId=<id>` query parameter for Stage 6 Active Sessions deep jump)
   - Reserved redirect-hook slots (not registered as screens in Stage 1):
     - `/lock` (Stage 2 — mandatory App Lock gate)
     - `/onboarding` (Stage 8 — skippable first-launch onboarding)
   - Provide a localized `errorBuilder` fallback screen with a safe action returning to `/servers`.
   - Use `state.uri.path` / `state.matchedLocation` inside redirect logic (never deprecated location getters).
4. **Use Flutter's native overlay/navigation mechanisms for local interactions:**
   - Dialogs (`showDialog`), bottom sheets (`showModalBottomSheet`, including the closed-by-default Shortcuts sheet), popup menus, and snackbars stay on Flutter's native Navigator/Overlay — NOT `go_router` routes.
5. **Non-negotiable boundary — Terminal Tabs are NOT application routes:**
   - Creating, renaming, reordering, switching, and closing Terminal Tabs, as well as owning their live SSH/PTY sessions, are managed exclusively by the Terminal and Sessions features independently of `go_router`.
   - Navigating away from `/servers/:serverId/projects/:projectId/terminal` MUST NOT automatically disconnect any active SSH session.

## Alternatives Considered

- **Imperative Navigator 1.0 (`Navigator.push` / `onGenerateRoute`):** Adequate for simple linear flows, but clumsy for `StatefulShellRoute.indexedStack`, redirect gating (App Lock), and parameterized deep jumps from Active Sessions or Global Search.
- **`auto_route`:** Offers strong typed route generation, but introduces `build_runner` codegen, conflicting with the team's preference to avoid unnecessary code generation (`ADR-0001`).
- **Modeling Terminal Tabs as nested `go_router` sub-routes:** Explicitly rejected. Coupling tab state and volatile PTY sessions to URL/navigation stack history risks accidental disconnects, broken reorder/close semantics, and bloated back-button stacks.

## Consequences & Trade-offs

- **Positive:**
  - Clean declarative route hierarchy matching `Servers → Projects → Project Terminal`.
  - Clean integration point for Stage 2 App Lock redirects and Stage 6/8 deep jumps.
  - Preserves each top-level tab's scroll/navigation state via `StatefulShellRoute.indexedStack`.
  - Complete isolation between UI route lifecycle and SSH session lifecycle.
- **Negative / Risks:**
  - Misusing `ref.watch` inside the `GoRouter` provider would recreate the router and destroy navigation history; enforce `refreshListenable` when dynamic redirects are added.
  - Path/query parameters (`serverId`, `projectId`, `tabId`) are strings and must be validated defensively by destination screens when entities are missing or deleted.

## Verification / Implementation Notes

- Centralize route path constants and `AppRoutes` helpers in `lib/app/navigation/app_routes.dart`.
- Expose `goRouterProvider` in `lib/app/navigation/app_router.dart` using `rootNavigatorKey`.
- Keep Stage 1 navigation tests focused on: initial route `/servers`, branch switching preserving shell state, unknown route fallback via `errorBuilder`, and safe back navigation.
- Note: Any future deep links on Android are NOT required in Stage 1 and are not configured in `AndroidManifest.xml`.
