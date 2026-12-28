# Database & Persistence Conventions

These rules apply whenever an AI agent creates or changes local database
schemas, migrations, storage keys, models, serialization (`fromJson`/`toJson`),
repositories, enums, or related application logic in this Flutter/Dart project.

## 1. Review Existing Code & Docs First

Before making persistence or model changes:

1. Read relevant feature documentation in `docs/`.
2. Inspect the existing models, storage/repository classes, database schemas
   or migrations, enums, serialization logic, validation rules, and tests.
3. Follow established project conventions and reuse existing enums, models,
   and storage helpers where appropriate.
4. Identify effects on existing stored data, app upgrades, queries, forms,
   and related features.
5. If requirements conflict with existing behavior or a safe migration path
   is unclear, ask before proceeding.
6. Do not assume documentation is accurate when the implementation says
   otherwise; reconcile discrepancies deliberately.

## 2. Local Storage, Schema Migrations & Secrets

- Keep local database and storage schemas versioned and backwards-compatible
  so app updates never corrupt or lose existing user data.
- Write explicit schema migration steps or safe fallback-decoding logic when
  adding, renaming, or altering stored fields. Do not change a populated
  field's type without accounting for existing persisted records.
- **Never store sensitive credentials in plain storage.** SSH passwords,
  private keys, passphrases, and auth tokens must never be saved in plain
  SQLite, JSON files, or SharedPreferences. Store secrets in platform secure
  storage and keep only non-sensitive metadata or key references in local
  storage.
- Follow whatever persistence package and pattern the project establishes
  (e.g., SQLite/Drift, local JSON, SharedPreferences) consistently across
  repositories, models, and tests.

## 3. Fixed-Value Fields Must Use Dart Enhanced Enums

Fields representing a defined set of possible values — such as connection
status, authentication method, key type, or state — must use a Dart 3
enhanced enum with explicit, stable string values.

```dart
enum AuthMethod {
  password('password'),
  privateKey('private_key');

  const AuthMethod(this.value);

  final String value;

  static AuthMethod fromValue(String value) {
    return AuthMethod.values.firstWhere(
      (method) => method.value == value,
      orElse: () => throw FormatException('Unknown AuthMethod: $value'),
    );
  }
}
```

Rules:

- **Always persist the enum's explicit string `value` — never `.index`.**
  Using `.index` breaks persisted data if enum cases are reordered or removed.
- Reuse an existing enum when it represents the same domain concept; do not
  create duplicate enums.
- Use enum values rather than scattered raw strings in application logic.
- Handle unknown or legacy persisted values safely (fail loudly or map to an
  explicit fallback depending on the feature's contract).
- Do not create an enum for genuinely free-form text or values that users
  define without a fixed set.
- Before adding, renaming, or removing cases, inspect existing persisted
  values and callers to avoid breaking compatibility.

## 4. Models, Immutability & Serialization

- Prefer immutable Dart model classes (`const` constructors where possible,
  `final` fields, and `copyWith` when updates are needed).
- Keep `fromJson`/`toJson` (or table mappers) and input validation consistent
  with the project's established conventions.
- Validate required fields and value types when decoding persisted or
  imported data.
- Keep technical identifiers, secrets, and machine-readable values out of
  display-formatting logic.

## 5. Tests and Documentation

Every new feature or change affected by these conventions must include or
update automated Flutter/Dart tests (`flutter_test` / `test`) in the same
change.

Test relevant behavior, including:

- Serialization and deserialization round-trips (`fromJson`/`toJson` or table
  mapping).
- Enum parsing for accepted values, unknown values, and invalid values.
- Schema migration and backwards compatibility when existing stored data is
  affected.
- Validation and edge cases appropriate to the feature.
- Secure storage handling (using fakes/mocks — never real secrets or live
  remote servers).

For each new feature, create its own `docs/<feature_name>.md` file using
`snake_case` as required by `.ai/guidelines/feature_docs.md`. For an existing
feature, update its documentation and add a `Changed in vX.Y.Z: ...` note
under Notes without changing its original Version added. Use the project's
version source (`pubspec.yaml` or `CHANGELOG.md`); never guess a version.

Run the targeted tests (`flutter test test/<path>_test.dart`), the full test
suite (`flutter test`), and static analysis (`flutter analyze`). Report the
actual results and any failures; never claim success if tests were not run
or failed.

## 6. Completion Summary

When finishing work, summarize:

- The relevant existing features, docs, and code reviewed.
- The schema, models, enums, serialization, validation, and behavior changed.
- The feature documentation added or updated.
- The tests added or updated and the actual test and analysis results.
- Any migration risks, compatibility concerns, or unresolved questions.
