import 'package:flutter/services.dart';

import '../domain/background_session_bridge.dart';

/// Production [BackgroundSessionBridge] backed by native Kotlin
/// `SshSessionForegroundService` and `NotificationManager` channels.
class MethodChannelBackgroundSessionBridge implements BackgroundSessionBridge {
  const MethodChannelBackgroundSessionBridge();

  static const MethodChannel _channel = MethodChannel(
    'com.mix_code.ssh_manager/background_sessions',
  );

  @override
  Future<bool> startOrUpdateForegroundService({
    required String title,
    required String body,
  }) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'startOrUpdateForegroundService',
        <String, Object?>{'title': title, 'body': body},
      );
      return result ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<void> stopForegroundService() async {
    try {
      await _channel.invokeMethod<void>('stopForegroundService');
    } on MissingPluginException {
      // Non-Android / unit test environments safely ignore missing plugin.
    }
  }

  @override
  Future<bool> showCommandCompleteNotification({
    required int notificationId,
    required String title,
    required String body,
  }) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'showCommandCompleteNotification',
        <String, Object?>{
          'notificationId': notificationId,
          'title': title,
          'body': body,
        },
      );
      return result ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> hasNotificationPermission() async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'hasNotificationPermission',
      );
      return result ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> requestNotificationPermission() async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'requestNotificationPermission',
      );
      return result ?? false;
    } on MissingPluginException {
      return false;
    }
  }
}
