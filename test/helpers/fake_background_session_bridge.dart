import 'package:ssh_manager/features/sessions/domain/background_session_bridge.dart';

/// Deterministic fake [BackgroundSessionBridge] recording FGS and notification
/// calls without touching Android platform channels.
class FakeBackgroundSessionBridge implements BackgroundSessionBridge {
  FakeBackgroundSessionBridge({this.permissionGranted = true});

  bool permissionGranted;
  bool foregroundServiceRunning = false;
  int startOrUpdateCalls = 0;
  int stopCalls = 0;
  String? lastForegroundTitle;
  String? lastForegroundBody;

  final List<({int id, String title, String body})> sentNotifications =
      <({int id, String title, String body})>[];

  @override
  Future<bool> startOrUpdateForegroundService({
    required String title,
    required String body,
  }) async {
    startOrUpdateCalls++;
    foregroundServiceRunning = true;
    lastForegroundTitle = title;
    lastForegroundBody = body;
    return true;
  }

  @override
  Future<void> stopForegroundService() async {
    stopCalls++;
    foregroundServiceRunning = false;
  }

  @override
  Future<bool> showCommandCompleteNotification({
    required int notificationId,
    required String title,
    required String body,
  }) async {
    if (!permissionGranted) {
      return false;
    }
    sentNotifications.add((id: notificationId, title: title, body: body));
    return true;
  }

  @override
  Future<bool> hasNotificationPermission() async => permissionGranted;

  @override
  Future<bool> requestNotificationPermission() async => permissionGranted;
}
