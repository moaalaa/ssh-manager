# Stage 4 — Projects, Templates & Project Settings

- **Status:** Accepted
- **User Accepted:** Yes

## Objective

Deliver the Project configuration workflow on top of accepted Servers, including templates, duplication, notes, shortcuts configuration, and Manual/Auto Connect preferences.

## Dependencies

- Stage 3 accepted.
- Server and SSH key reference contracts available.
- Terminal input/shortcut insertion contract agreed without depending on terminal widgets.

## Scope & Deliverables

1. Implement Project model/repository/schema with server ownership, path, type, key reference, settings, and connection preference.
2. Implement project list, add/edit, details, delete, and duplicate flows.
3. Ensure deleting a Project never deletes its Server.
4. Support independent copies of the same logical project on different Servers.
5. Implement built-in Laravel/Node/Flutter/Custom templates and custom template create/edit/delete/reuse.
6. Template editing supports shortcut/group add, rename, remove, and reorder; templates contain no secrets.
7. Implement Project Notes as separately persisted plain text.
8. Implement Manual and Auto Connect preference storage and navigation contract; actual session orchestration is owned by Stage 6.
9. Implement project-specific settings and per-project notification preference model only where needed by later stages.
10. Ensure duplication copies configuration and shortcuts/groups, retains a valid key reference, and excludes terminal sessions and command history.

## Out of Scope

- Creating or restoring live shell sessions.
- Terminal output, command history implementation, and terminal tabs.
- Global shortcuts behavior and terminal insertion UI beyond a stable contract.
- SFTP.

## Verification & Tests

- Unit tests for project validation, template application, duplicate-copy rules, and key-reference behavior.
- Migration and serialization tests.
- Widget tests for create/edit/delete/duplicate/template/notes flows and empty/error states.
- Verify deleting a project leaves its server and other projects intact.
- Run targeted tests, full `flutter test`, `dart format`, and `flutter analyze`.
- Add/update `docs/projects.md` and `docs/project_templates.md`.

## Exit Criteria

- Project CRUD, templates, duplication, notes, and connection preferences work end-to-end.
- Project/server/key relationships are validated and migration-safe.
- Tests/checks pass and docs match implementation.
- User reviews and explicitly accepts Stage 4.