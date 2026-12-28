# Proposed Flutter Code Structure

**Status:** Proposal for review. This is a responsibility map, not a request to create these directories immediately.

## Approach

Use feature-first organization with explicit layers inside features where separation provides value. Shared infrastructure belongs in core; reusable app-level UI belongs in shared. Avoid a giant global widgets folder and avoid splitting every small class into an abstraction without a reason.

## Proposed tree

```text
lib/
  app/
    app.dart
    bootstrap/
    navigation/
    theme/
    localization/
  core/
    errors/
    logging/
    security/
    storage/
    platform/
    utils/
  shared/
    design_system/
      tokens/
      components/
    models/                 # Only genuinely cross-feature value types
  features/
    onboarding/             # presentation/
    app_lock/               # domain/, data/, presentation/
    servers/                # domain/, data/, presentation/
    projects/               # domain/, data/, presentation/
    ssh_keys/               # domain/, data/, presentation/
    ssh/                    # domain/, data/
    terminal/               # domain/, data/, presentation/
    shortcuts/              # domain/, data/, presentation/
    templates/              # domain/, data/, presentation/
    sessions/               # domain/, presentation/
    search/                 # domain/, presentation/
    settings/               # domain/, data/, presentation/
    diagnostics/            # domain/, data/, presentation/
test/
  core/
  features/
  shared/
```

Final folder names and boundaries may change after reviewing dependencies and package choices. Do not create empty folders merely to match this diagram.

## Layer responsibilities

### Presentation
- Screens, route-level composition, feature-specific UI components.
- State holders/controllers/view models, depending on selected state management.
- Converts user interaction into application use cases.
- Renders explicit loading, empty, error, and success states.
- Must not open SSH sockets, execute SQL, or read secret storage directly.

### Domain
- Product concepts, business rules, value objects, and use-case contracts.
- Defines interfaces where infrastructure is needed.
- Must not depend on Flutter widgets, UI libraries, or concrete storage/SSH implementations.

### Data / infrastructure
- Implements domain contracts using local database, secure storage, SSH transport, platform APIs, and file access.
- Maps persisted/transport data to domain models.
- Owns serialization and external-library integration.
- Must not contain presentation decisions.

### Core
- Cross-feature technical capabilities: secure storage, logging/redaction, persistence primitives, platform integration, and error foundations.
- Must not become a home for unrelated feature logic.

### Shared design system
- Semantic tokens, themes, and documented reusable visual components.
- No SSH business rules or persistence logic.

## Important ownership boundaries

| Concern | Owner |
|---|---|
| Server and project configuration rules | Relevant feature domain |
| Credential references and key lifecycle | SSH keys / security boundary |
| SSH connection and PTY lifecycle | SSH infrastructure / session domain |
| Terminal rendering and command input UX | Terminal presentation |
| Active session registry and limits | Session management |
| Shortcut variables and command insertion | Shortcuts feature + terminal input contract |
| Local configuration persistence | Data implementations behind contracts |
| Secret encryption and retrieval | Core security infrastructure |
| App and Terminal themes | App theme / Terminal theme settings respectively |
| Sanitized diagnostics | Core logging + diagnostics feature |

## Dependency direction

Preferred direction: presentation → application/domain contracts ← data implementations.

Feature-to-feature dependencies should be explicit and narrow. For example, Shortcuts may request insertion into the active terminal input through a defined interface; it must not reach into Terminal screen widgets or mutate their internal state.

The Terminal UI depends on a session abstraction, not a concrete SSH library. SSH implementation must not know about Flutter widgets.

## Testing boundaries

- Domain: unit tests for rules and use cases.
- Data/infrastructure: adapter tests, serialization, secure-storage behavior, SSH lifecycle tests with controlled fakes where possible.
- Presentation: widget tests for layout, states, accessibility semantics, and interactions.
- Integration: critical flows such as add server → test connection → save → add project → connect → execute command.
- Security: tests ensuring secrets are redacted and never serialized into readable exports or logs.

## Decision Status

See the [ADR Index](adr/README.md) — all 12 core architecture decisions (`ADR-0001`–`ADR-0012`) are **Approved**:
- **Stage 1 Foundation:** Riverpod without codegen ([ADR-0001](adr/0001-state-management-riverpod.md)), `go_router` 3-tab shell ([ADR-0002](adr/0002-navigation-go-router.md)), `gen-l10n` + ARB + `LtrBoundary` ([ADR-0003](adr/0003-localization-and-directionality.md)), Android `minSdk = 29` & `com.mix_code.ssh_manager` ([ADR-0004](adr/0004-minimum-android-sdk.md)), `material_ui` + owned tokens & hybrid motion ([ADR-0005](adr/0005-ui-architecture-and-design-system.md)), this feature-first layout ([ADR-0006](adr/0006-code-organization-and-boundaries.md)), and `shared_preferences` UI prefs + test harness ([ADR-0007](adr/0007-preferences-boundary-and-testing-foundation.md)).
- **Stage 2–8 (packages installed only in owning stages):** Drift ([ADR-0008](adr/0008-local-database-drift.md)), security/App Lock/backup crypto ([ADR-0009](adr/0009-security-storage-app-lock-and-backup-crypto.md)), `dartssh2` + SSH config import ([ADR-0010](adr/0010-ssh-engine-and-config-import.md)), `xterm3` + limits + history ([ADR-0011](adr/0011-terminal-renderer-limits-and-command-history.md)), and `specialUse` FGS + notifications + haptics + screen spec order ([ADR-0012](adr/0012-background-sessions-notifications-haptics-and-screen-specs.md)).
- **Follow-ups:** Stage 6 FGS implementation spike (`flutter_foreground_task` vs thin Kotlin service); Stage 9 profiling of session/scrollback defaults.