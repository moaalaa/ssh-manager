# Stage 9 — Release Hardening & Acceptance

- **Status:** Pending
- **User Accepted:** No

## Objective

Validate the integrated initial-release experience across security, SSH reliability, terminal usability, Android lifecycle, accessibility, localization, performance, and release packaging.

## Dependencies

- Stages 1–8 accepted.
- No unresolved release-blocking decisions.
- Target Android support matrix and release signing/distribution requirements confirmed.

## Scope & Deliverables

1. Run complete unit, widget, integration, and platform test suites; close all release-blocking failures.
2. Exercise critical end-to-end journeys: first launch/App Lock → add server → trust host → save → create project → connect → execute interactive command → switch tabs/projects → background notification → reopen.
3. Validate security boundaries: secret storage, key lifecycle, host fingerprint changes, log redaction, sensitive-screen capture protection, encrypted backup, JSON exclusion.
4. Validate terminal behavior with representative interactive programs and shell output, including ANSI, resizing, keyboard toolbar, multiline paste, selection, and reconnect semantics.
5. Validate concurrent sessions, configured limits, app background/foreground transitions, process recreation, and OS termination limitations.
6. Validate Arabic RTL and English LTR across screens, with terminal always LTR; test TalkBack, dynamic text scaling, contrast, touch targets, and Reduce Motion.
7. Profile memory and output-buffer limits under sustained output and multiple sessions; tune only against measured evidence.
8. Verify app does not fabricate remote progress/success and handles failure, timeout, and disconnect clearly.
9. Verify Android permissions, foreground service declarations, notification channels, app identity, release signing, and build outputs.
10. Review all feature docs against actual code and ensure architecture/ADR decisions are current.

## Out of Scope

- New product features not in the accepted initial-release scope.
- Phase B SFTP work.
- Cloud/backend features or deferred product ideas.

## Verification & Tests

- Full `flutter test`, integration tests, `dart format --set-exit-if-changed`, and `flutter analyze`.
- Android debug and release builds on the agreed support baseline.
- Device-level manual acceptance matrix covering supported Android versions and at least one constrained-memory scenario.
- Record exact commands, outcomes, known limitations, and unresolved non-blocking risks.
- No test may depend on an uncontrolled live production server; use dedicated test infrastructure for manual/device acceptance.

## Exit Criteria

- All release-blocking acceptance criteria pass.
- Security, data integrity, terminal truthfulness, accessibility, and lifecycle limitations are documented.
- All feature docs and ADRs reflect shipped behavior.
- User explicitly signs off the initial release.