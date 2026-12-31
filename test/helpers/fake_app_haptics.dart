import 'package:ssh_manager/core/feedback/app_haptics.dart';

/// Test fake recording haptic feedback calls without touching platform APIs.
class FakeAppHaptics implements AppHaptics {
  FakeAppHaptics({this.enabled = true});

  bool enabled;
  int selectionClicks = 0;
  int lightImpacts = 0;
  int mediumImpacts = 0;

  @override
  Future<void> selectionClick() async {
    if (enabled) {
      selectionClicks++;
    }
  }

  @override
  Future<void> lightImpact() async {
    if (enabled) {
      lightImpacts++;
    }
  }

  @override
  Future<void> mediumImpact() async {
    if (enabled) {
      mediumImpacts++;
    }
  }
}
