import 'package:flutter/services.dart';

/// Platform bridge toggling Android `FLAG_SECURE` on sensitive screens only
/// (never globally across the whole app).
abstract interface class ScreenSecurityService {
  Future<void> setSecure(bool enabled);
}

class MethodChannelScreenSecurityService implements ScreenSecurityService {
  const MethodChannelScreenSecurityService();

  static const MethodChannel _channel = MethodChannel(
    'com.mix_code.ssh_manager/screen_security',
  );

  @override
  Future<void> setSecure(bool enabled) async {
    try {
      await _channel.invokeMethod<void>('setSecureScreen', enabled);
    } on MissingPluginException {
      // Non-Android platforms or unit tests without native channel handler.
    }
  }
}

/// Reference-counted guard coordinator so nested sensitive screens never
/// prematurely clear `FLAG_SECURE`.
class ScreenSecurityCoordinator {
  ScreenSecurityCoordinator(this._service);

  final ScreenSecurityService _service;
  int _activeGuards = 0;

  bool get isSecured => _activeGuards > 0;

  Future<void> acquire() async {
    _activeGuards++;
    if (_activeGuards == 1) {
      await _service.setSecure(true);
    }
  }

  Future<void> release() async {
    if (_activeGuards == 0) {
      return;
    }
    _activeGuards--;
    if (_activeGuards == 0) {
      await _service.setSecure(false);
    }
  }
}
