## Review Existing Features First (mandatory)

Before you write any code for a new feature or a change, you MUST study what already exists. Do this first, not after.

1. List the files in `docs/` and read every doc related to your task. Match by feature name, and also by the screens/widgets, services/repositories, state controllers/notifiers, models/storage, or routes your task will touch (use the "Files" and "What it touches" sections of each doc to find overlap).
2. Open the real code in `lib/` listed in those docs' "Files" sections. Docs can be outdated, so the code is the source of truth.
3. Reuse existing widgets, services, repositories, models, enums, state management, themes, and conventions instead of creating duplicates. Follow the patterns the old features already use (naming, structure, validation, error handling).
4. Identify what your change could break: shared models or storage schemas, shared services (such as SSH sessions or secure storage), routes, shared widgets, config. Check those callers before editing.
5. If an old feature's doc is missing or wrong, fix or create it as part of your change.
6. If the docs and code conflict, or the intent is unclear, ask the user before continuing.
7. In your final summary, state which existing features you reviewed and how they relate to the new work.

## Feature Documentation (mandatory)

Every time you add a new feature, you MUST create a documentation file for it in the `docs/` directory **in the same change**. A feature is not finished until its doc exists.

### File naming

- Location: `docs/` (create it if missing)
- Name: feature name in `snake_case` + `.md`
- Examples: `docs/server_profiles.md`, `docs/ssh_connection.md`, `docs/terminal_session.md`

### Required template

```md
# <Feature Name>

- **Version added:** vX.Y.Z
- **Status:** active | deprecated | removed

## Summary
One to three sentences: what the feature does and why it exists.

## Input
What goes in, with type and meaning: route arguments, widget props, user/form inputs,
local/secure storage reads, SSH command inputs, config and platform values.

## Output
What comes out, with type and meaning: UI screens/states, navigation changes,
local/secure storage writes, files created, SSH commands executed, streams/notifiers emitted.

## Flow
Numbered steps from input to output, e.g. Screen/Widget -> Controller/Notifier -> Service/Repository -> Storage/SSH -> UI State.

## Files
Every file that belongs to the feature, with a one-line role.
- `lib/features/...` - what it does
- `lib/services/...` - what it does

## What it touches
Anything the feature reads or modifies outside its own files: shared services,
local database/storage tables or keys, secure storage keys, routes, shared widgets/theme,
packages/plugins, platform channels.

## Tests
Every test file for the feature, with what it covers.
- `test/..._test.dart` - what it covers
- `integration_test/..._test.dart` - what it covers

## Notes
Limitations, edge cases, gotchas. (Optional)
```

### Rules

1. One feature = one file. Never merge features into one doc.
2. **Version added** is the version the feature ships in. Take it from the project's version source (`pubspec.yaml` `version:` field, e.g. `0.1.0+1` -> `v0.1.0`, or `CHANGELOG.md` if present). If unclear, ask the user; do not guess.
3. Document what the code actually does, with real file paths.
4. When you change an existing feature, update its doc and add `Changed in vX.Y.Z: <what changed>` under Notes. Never change "Version added".
5. When you remove a feature, set Status to `removed` with the version. Do not delete the doc.
6. Before starting work, check `docs/` for docs of related features.
7. Do not report a task as done until the doc is written and its tests pass.

## Testing (mandatory)

Every new feature or change MUST ship with automated tests written with **Flutter/Dart (`flutter_test` / `test`)**, in the same change as the code and the doc.

1. **Widget & feature tests** (`test/`): cover screens, widgets, and user flows using `testWidgets` and `WidgetTester`. Test the success path, form validation failures, loading/error/empty states, and edge cases.
2. **Unit tests** (`test/`): cover isolated Dart logic such as services, repositories, models, JSON serialization, enums, parsers, and controllers/notifiers. Unit tests must not need widget pumping.
3. **Integration tests** (`integration_test/` when applicable): cover full end-to-end app flows across screens and navigation.
4. Use idiomatic Dart/Flutter test structure: `group('...', () {})`, `test('...', () {})`, `testWidgets('...', (tester) async {})`, `setUp`/`tearDown`, and `expect(...)` assertions. Follow how existing tests in `test/` are written.
5. **Fake or mock external dependencies** (SSH clients, network sockets, secure storage, file system, platform channels) through interfaces, dependency injection, or test doubles. Never rely on live remote SSH servers in automated unit or widget tests.
6. Name test files `<feature_or_unit>_test.dart`, matching the source file or the `snake_case` feature doc name (e.g. `test/features/ssh_connection_test.dart`).
7. When you change an existing feature, update its tests and add tests for the new behavior. Never delete or weaken a test to make it pass; fix the code or ask the user.
8. When fixing a bug, first add a failing test that reproduces it, then fix it.
9. Run targeted tests with `flutter test test/<path>_test.dart`, then the full suite with `flutter test`, and run static analysis with `flutter analyze`. Do not report the task as done if any test or analysis check fails.
10. List the test files in the feature doc's "Tests" section.
11. In your final summary, say which tests you added or changed and the actual results of the runs.
