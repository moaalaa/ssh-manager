# ADR-0004: Minimum Android SDK — API 29 (Android 10)

- **Status:** Approved
- **Date:** 2026-12-29
- **Stage:** Stage 1 (Android build configuration baseline)
- **Related Decisions / Docs:** `SSHM-16`, [Product Requirements §6–7, §5.7–5.8](../../idea/README.md), [Stage 2 Plan](../../../plans/ssh_manager_stages/stage-02-local-data-and-security.md), [Stage 6 Plan](../../../plans/ssh_manager_stages/stage-06-terminal-tabs-and-session-lifecycle.md), [ADR-0009](0009-security-storage-app-lock-and-backup-crypto.md), [ADR-0012](0012-background-sessions-notifications-haptics-and-screen-specs.md)

## Context

Verified current Android configuration in this repository:
- `android/settings.gradle.kts`: AGP `9.3.1`, Kotlin `2.4.20`.
- `android/gradle/wrapper/gradle-wrapper.properties`: Gradle `9.5.0`.
- `android/app/build.gradle.kts`:
  - `compileSdk = flutter.compileSdkVersion` (verified `36` in Flutter `3.50.3` `FlutterExtension.kt`)
  - `targetSdk = flutter.targetSdkVersion` (verified `36`)
  - `minSdk = flutter.minSdkVersion` (verified `24` — Android 7.0 Nougat)
  - `ndkVersion = flutter.ndkVersion` (verified `"28.2.13676358"`)
  - JVM target: Java `17` / Kotlin `JVM_17`
  - Placeholder identity: `namespace = "com.example.ssh_manager"`, `applicationId = "com.example.ssh_manager"`
- `android/app/src/main/kotlin/com/example/ssh_manager/MainActivity.kt`: default `FlutterActivity`.
- `android/app/src/main/AndroidManifest.xml`: launcher activity only (no permissions yet).

SSH Manager is a security-sensitive Android app that requires:
- Persistent non-secret UI preferences (`shared_preferences`, Stage 1)
- Android Keystore-backed secret storage (Stage 2)
- Biometric + PIN mandatory App Lock (Stage 2)
- Direct SSH networking (Stage 3)
- Foreground Service + persistent notification + per-project command-completion notifications (Stage 6)

### Verified Plugin `minSdk` Reference Matrix

| Package | Version Reference (Dec 2026) | Android `minSdk` | Stage & Notable Android Requirement |
|---|---|---|---|
| `flutter_riverpod` | `^3.5.0` | Any (Dart/Flutter) | Stage 1 — none |
| `go_router` | `^18.2.1` | Any (Dart/Flutter) | Stage 1 — none |
| `shared_preferences` | `^2.5.6` | `24` | Stage 1 — non-secret UI prefs only |
| `flutter_secure_storage` | `^10.x` | `23` | Stage 2 — RSA-OAEP / AES-GCM Keystore ciphers |
| `local_auth` | `^3.x` | `24` | Stage 2 — requires `FlutterFragmentActivity` + `USE_BIOMETRIC` |
| `drift` / `drift_flutter` | `^2.35.x` | `21–24` | Stage 2 (`SSHM-03`) |
| `dartssh2` | `^4.5.1` | Pure Dart | Stage 3 (`SSHM-05`) |
| `xterm3` | `^6.4.0` | Pure Flutter | Stage 5 (`SSHM-06`) |
| `flutter_foreground_task` *(or Kotlin FGS)* | `^10.x` | `21+` | Stage 6 — `specialUse` FGS + notification |
| `flutter_local_notifications` | `^23.x` | `21+` | Stage 6 — verify `compileSdk` & desugaring |

## Decision

1. **Pin `minSdk = 29` (Android 10)** explicitly in `android/app/build.gradle.kts`, replacing `minSdk = flutter.minSdkVersion`.
2. **Continue inheriting** `compileSdk = flutter.compileSdkVersion` (`36`), `targetSdk = flutter.targetSdkVersion` (`36`), and `ndkVersion = flutter.ndkVersion` so the project stays aligned with Flutter SDK upgrades.
3. **Keep `MainActivity` extending `FlutterActivity` and do NOT modify `AndroidManifest.xml` permissions in Stage 1.**
   - Only relocate `MainActivity.kt` to match the final package name (item 4 below).
   - `MainActivity` migration from `FlutterActivity` to `FlutterFragmentActivity` belongs to Stage 2 (when `local_auth` is added).
   - `android:allowBackup="false"` and permissions (`USE_BIOMETRIC`, `INTERNET`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_SPECIAL_USE`, `POST_NOTIFICATIONS`, `WAKE_LOCK`) belong strictly to their owning stages (2, 3, 6).
4. **Set final Android `namespace` and `applicationId` to `"com.mix_code.ssh_manager"` in Stage 1** (replacing placeholder `com.example.ssh_manager`):
   - Update `namespace` and `applicationId` in `android/app/build.gradle.kts`.
   - Move `android/app/src/main/kotlin/com/example/ssh_manager/MainActivity.kt` → `android/app/src/main/kotlin/com/mix_code/ssh_manager/MainActivity.kt` with `package com.mix_code.ssh_manager`, and remove the empty `com/example/ssh_manager/` directory.

## Alternatives Considered

| Option | Approx. Active Reach | Key Pros | Key Cons / Trade-offs |
|---|---|---|---|
| **API 24 (Android 7.0)** — Flutter default | ~99.4% | Widest legacy device reach; no Gradle override needed | Android 7 is security-EOL (since 2019); lacks native `NotificationChannel`, Oreo+ foreground-service model, Adaptive Icons, native `BiometricPrompt`, and native `java.time` |
| **API 26 (Android 8.0)** | ~97–98% | Native `NotificationChannel`, unified Oreo+ foreground service model, Adaptive Icons, native `java.time` | Lacks native `BiometricPrompt` (introduced at 28, stabilized at 29), lacks Class 3 vs Class 2 `BiometricManager` separation, and lacks mature StrongBox API guarantees |
| **API 29 (Android 10)** — **Approved** | ~88–90% | Native Class 3 vs Class 2 `BiometricManager` / stabilized `BiometricPrompt`; mature StrongBox & AES-GCM Keystore baseline; Scoped Storage; native `NotificationChannel` & Oreo+ foreground services; ample headroom over every verified plugin | Drops ~10–12% of older active budget/secondary Android 7–9 devices |

## Consequences & Trade-offs

- **Positive:**
  - Strongest practical security and hardware-backed Keystore/biometric baseline without dropping modern Android devices.
  - Eliminates pre-Android 10 OEM `BiometricPrompt` workarounds and pre-Oreo notification/FGS fallbacks.
  - Full headroom above every verified Stage 1–6 package requirement.
- **Negative / Risks:**
  - Devices running Android 9 (Pie) or older (~10–12% of global active devices) cannot install the app.
  - StrongBox hardware availability must still be checked gracefully at runtime because not every Android 10+ device includes a dedicated StrongBox chip.

## Verification / Implementation Notes

- Replace `minSdk = flutter.minSdkVersion` with `minSdk = 29` and set `namespace` / `applicationId` to `"com.mix_code.ssh_manager"` in `android/app/build.gradle.kts` during Stage 1.
- Move `MainActivity.kt` to `android/app/src/main/kotlin/com/mix_code/ssh_manager/MainActivity.kt` (`package com.mix_code.ssh_manager`), still extending `FlutterActivity`, and remove the empty `com/example/ssh_manager/` folder.
- Verify Android build compatibility with `flutter build apk --debug` at the end of Stage 1.
- Re-check `compileSdk` / desugaring requirements when adding `flutter_local_notifications` and foreground-service tooling in Stage 6.
