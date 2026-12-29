/// Biometric hardware/enrollment state reported by the host Android device.
enum BiometricAvailability { available, notEnrolled, unavailable }

/// Outcome of a single biometric authentication attempt.
enum BiometricAuthResult {
  authenticated,
  cancelled,
  failed,
  lockedOut,
  unavailable,
}

/// Pure-Dart biometric authentication contract (zero Flutter/local_auth
/// imports inside `domain/`).
abstract interface class BiometricAuthenticator {
  Future<BiometricAvailability> checkAvailability();

  Future<BiometricAuthResult> authenticate({required String localizedReason});
}
