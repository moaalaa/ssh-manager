# Stage 1 — Technical Foundation & App Shell

- **Status:** Pending
- **User Accepted:** No

## Objective

Turn the Flutter starter scaffold into the agreed application foundation: freeze the initial architecture and package choices, establish the app shell and navigation, and implement the shared semantic design foundation and localization infrastructure needed by subsequent complete features.

## Dependencies

- Stage 0 accepted (`User Accepted: Yes`) and blocking decisions resolved.
- Approved hybrid direction: shadcn-inspired general app UI, Warp-inspired Terminal, shared semantic tokens.

## Scope & Deliverables

1. Record ADRs for state management, navigation, code organization, localization, and UI component strategy.
2. Confirm Android support baseline and package compatibility before adding dependencies.
3. Replace the Hello World composition with an application bootstrap and root app structure.
4. Establish feature-first folder conventions without creating empty placeholder modules.
5. Implement selected routing and explicit navigation boundaries.
6. Implement Arabic/English localization infrastructure, app-language selection contract, RTL/LTR handling, and an invariant LTR terminal direction boundary.
7. Implement semantic app/terminal design tokens and Light/Dark app themes; exact values must match accepted design decisions.
8. Build only reusable shared UI primitives justified by the approved screen inventory; document their API, variants, states, and accessibility behavior.
9. Add the initial test harness, test utilities, and fake-friendly dependency composition.

## Out of Scope

- Server/project persistence or CRUD.
- Credential storage, app lock, SSH, PTY, or terminal sessions.
- Full screen implementations beyond the app shell and foundation previews.
- SFTP or any Phase B type.

## Verification & Tests

- Unit tests for token/theme selection and localization/locale-direction rules.
- Widget tests for app bootstrap, route behavior, theme switching, and Arabic/English direction.
- Verify terminal subtree remains LTR under Arabic app locale.
- Run targeted tests, then `flutter test`.
- Run `dart format` and `flutter analyze` with zero issues.
- Add/update relevant `docs/<feature>.md` files using version `v0.1.0` only if that is the actual shipping version; otherwise confirm the version source before documenting.

## Exit Criteria

- ADRs and app foundation are reviewed and accepted.
- No feature depends on concrete global state or infrastructure singletons without an explicit boundary.
- All tests, formatting, and analysis pass.
- Relevant feature documentation matches implemented behavior.
- User reviews and explicitly accepts Stage 1.