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

## Not decided yet

This proposal intentionally does not select Riverpod, Bloc, Provider, GetIt, GoRouter, a database, or an SSH package. Compare candidates against project needs and record the decision before introducing them.