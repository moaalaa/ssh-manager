/// Pure-Dart platform bridge for Android Foreground Service and
/// command-completion notifications (`ADR-0012`).
abstract interface class BackgroundSessionBridge {
  Future<bool> startOrUpdateForegroundService({
    required String title,
    required String body,
  });

  Future<void> stopForegroundService();

  Future<bool> showCommandCompleteNotification({
    required int notificationId,
    required String title,
    required String body,
  });

  Future<bool> hasNotificationPermission();

  Future<bool> requestNotificationPermission();
}
