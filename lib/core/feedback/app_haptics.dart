import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_preferences_providers.dart';

/// Abstraction for app-level haptic feedback (`ADR-0012` / §9.3).
abstract class AppHaptics {
  Future<void> selectionClick();
  Future<void> lightImpact();
  Future<void> mediumImpact();
}

/// Default implementation calling Flutter's built-in [HapticFeedback] only
/// when the user's haptic preference is enabled.
class FlutterAppHaptics implements AppHaptics {
  const FlutterAppHaptics({required this.isEnabled});

  final bool Function() isEnabled;

  @override
  Future<void> selectionClick() async {
    if (!isEnabled()) {
      return;
    }
    await HapticFeedback.selectionClick();
  }

  @override
  Future<void> lightImpact() async {
    if (!isEnabled()) {
      return;
    }
    await HapticFeedback.lightImpact();
  }

  @override
  Future<void> mediumImpact() async {
    if (!isEnabled()) {
      return;
    }
    await HapticFeedback.mediumImpact();
  }
}

/// Overridable haptics provider (fake injected in automated tests).
final appHapticsProvider = Provider<AppHaptics>(
  (ref) => FlutterAppHaptics(
    isEnabled: () =>
        ref.read(appPreferencesControllerProvider).value?.hapticsEnabled ??
        true,
  ),
);
