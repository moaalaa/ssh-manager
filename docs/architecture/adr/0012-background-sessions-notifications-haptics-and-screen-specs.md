# ADR-0012: Background Sessions, Notifications, Haptics & Screen Specification Order

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** **Stages 6–8** *(do NOT add plugins, FGS permissions, or notification channels in Stage 1)*
- **Related Decisions / Docs:** `SSHM-07`, `SSHM-17`, `SSHM-15`, [Product Requirements §5.7–5.8, §9.3](../../idea/README.md), [Screen Inventory](../../design/screens/README.md), [ADR-0004](0004-minimum-android-sdk.md) (`minSdk = 29`)

## Context

Android 14–16 enforce strict Foreground Service (`foregroundServiceType`) requirements, 6-hour/24-hour caps on `dataSync`, and runtime `POST_NOTIFICATIONS` permission. Meanwhile, SSH Manager must:
- Attempt to keep active interactive SSH sessions alive while backgrounded (without falsely promising the OS will never kill the process).
- Send command-completion notifications **only when backgrounded**, configurable per Project, identifying both Project and Tab names.
- Support an app-level haptic feedback toggle for key interactions.
- Follow a disciplined screen-specification order before implementing screens.

## Decision

### 1. Android Foreground Service (`SSHM-07` — Stage 6)
- Declare **`android:foregroundServiceType="specialUse"`** with an explicit `android.app.PROPERTY_SPECIAL_USE_FGS_SUBTYPE` manifest property describing persistent interactive SSH terminal sessions.
  - Avoids Android 15/16's **6-hour/24-hour `dataSync` time cap** and Google Play rejections for misusing `dataSync` or `remoteMessaging` on general SSH clients.
  - Note: If distributed on Google Play, complete the Play Console **App content → Foreground service permissions** declaration with a clear description and demo video.
- Start the foreground service only from direct user action (e.g., connecting a session) while the app is foregrounded, respecting Android 14+ background-start limits.
- **Deferred implementation spike (Stage 6):** Compare **`flutter_foreground_task` (`^10.x`)** vs a **thin native Kotlin Foreground Service via `MethodChannel`** during Stage 6 kickoff, picking whichever integrates cleanest with Dart isolate/SSH socket ownership (so SSH sockets stay alive reliably without duplicating isolates).

### 2. Notifications & Haptics (`SSHM-17` — Stages 6–8)
- Adopt **`flutter_local_notifications`** (`^23.x` range, verified at Stage 6 start; check `compileSdk` & core library desugaring requirements).
- Define **two separate Android `NotificationChannel`s**:
  1. **Active SSH Sessions** (low-importance, ongoing persistent foreground-service notification showing active count/status).
  2. **Command Completion** (default-importance, per-Project toggle, dispatched **only when app is backgrounded**, containing Project + Tab names — never emitted while foregrounded).
- Request `POST_NOTIFICATIONS` gracefully on Android 13+; never block core SSH usage if denied (surface clear status instead).
- Use Flutter's built-in **`HapticFeedback`** behind an app-level preference toggle (default enabled), mapped to agreed events: selecting a Shortcut, executing a command, switching Tabs, and connecting/disconnecting.

### 3. Screen Specification Order (`SSHM-15` — Ongoing)
- Write detailed screen specs (following [Screen Inventory](../../design/screens/README.md)) **just-in-time before each owning stage**, starting with the primary product flow:
  1. **Servers list / add-edit / details** (before Stage 3)
  2. **Projects list / add-edit / details** (before Stage 4)
  3. **Project Terminal & Tabs** (before Stages 5–6)
  4. **Supporting screens** (Active Sessions, Shortcuts, Templates, SSH Key Library, SSH Config Import, Global Search, Settings, App Lock, Diagnostics, Encrypted Backup/Restore & JSON Import/Export) right before their owning stages.

## Alternatives Considered

- **`dataSync` FGS type:** Hits Android 15/16's 6-hour/24-hour cap and Play Store policy scrutiny for non-transfer interactive shells.
- **`remoteMessaging` FGS type:** Intended for chat/messaging apps; high Play Store rejection risk for a general-purpose SSH terminal.
- **Third-party haptics plugin:** Unnecessary dependency when Flutter's native `HapticFeedback` covers the required interactions.

## Consequences & Trade-offs

- **Positive:**
  - `specialUse` matches the real interactive SSH session lifecycle without artificial 6-hour kills.
  - Separating notification channels lets users mute/customize completion alerts independently of the ongoing service indicator.
  - Zero premature Stage 1 dependencies; narrow Stage 6 spike chooses the cleanest FGS implementation.
- **Negative / Risks:**
  - Google Play review requires explicit justification + demo video for `specialUse`.
  - Aggressive OEM battery savers can still kill the process; UI/docs must never promise guaranteed background survival.

## Verification / Implementation Notes

- **Do NOT add `flutter_foreground_task`, `flutter_local_notifications`, or FGS/notification permissions in Stage 1.**
- During Stage 6, mock notification/service channels in unit and widget tests, verify foreground suppression of command-completion notifications, and test real behavior on Android 10–16 devices/emulators.
- **Stage 6 FGS & Notification Spike Resolution (`v0.1.0`):** Selected a **thin native Kotlin `SshSessionForegroundService` (`android:foregroundServiceType="specialUse"`) + native Android `NotificationChannel`s via `MethodChannel('com.mix_code.ssh_manager/background_sessions')`** on `minSdk = 29`. Chosen over `flutter_foreground_task` (which spawns a separate Dart isolate duplicating engine and SSH socket ownership) and over `flutter_local_notifications` (avoiding extra Gradle desugaring/KGP risk while calling Android 10+'s native `NotificationManager` directly).
