import 'package:ssh_manager/features/app_lock/domain/biometric_authenticator.dart';

/// Deterministic [BiometricAuthenticator] fake for App Lock tests.
class FakeBiometricAuthenticator implements BiometricAuthenticator {
  FakeBiometricAuthenticator({
    this.availability = BiometricAvailability.available,
    this.nextResult = BiometricAuthResult.authenticated,
  });

  BiometricAvailability availability;
  BiometricAuthResult nextResult;
  int authenticateCalls = 0;

  @override
  Future<BiometricAvailability> checkAvailability() async => availability;

  @override
  Future<BiometricAuthResult> authenticate({
    required String localizedReason,
  }) async {
    authenticateCalls++;
    return nextResult;
  }
}
