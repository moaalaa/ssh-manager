import 'package:ssh_manager/core/security/screen_security_service.dart';

/// Records Android `FLAG_SECURE` transitions without native platform channels.
class FakeScreenSecurityService implements ScreenSecurityService {
  bool isEnabled = false;
  final List<bool> history = <bool>[];

  @override
  Future<void> setSecure(bool enabled) async {
    isEnabled = enabled;
    history.add(enabled);
  }
}
