import 'dart:convert';

import '../../../core/security/pin_hasher.dart';
import '../../../core/security/secret_store.dart';
import '../../../core/storage/app_lock_config_repository.dart';
import '../../../core/storage/models/app_lock_config.dart';
import '../../../core/storage/models/app_lock_timeout.dart';
import '../../../core/time/clock.dart';
import 'biometric_authenticator.dart';

/// Error codes returned by [AppLockService] operations so presentation layers
/// map them cleanly to localized strings.
enum AppLockErrorCode {
  invalidPinFormat,
  pinMismatch,
  incorrectPin,
  lockedOut,
  biometricsUnavailable,
  biometricsFailed,
  notConfigured,
}

class PinAttemptResult {
  const PinAttemptResult({
    required this.succeeded,
    required this.config,
    this.errorCode,
  });

  final bool succeeded;
  final AppLockConfig config;
  final AppLockErrorCode? errorCode;
}

/// Pure-Dart domain service owning mandatory App Lock setup, PIN verification,
/// progressive failed-attempt cooldown, biometric delegation, and inactivity
/// auto-lock evaluation (ADR-0009).
///
/// Never auto-wipes user data on repeated PIN failures.
class AppLockService {
  AppLockService({
    required this._configRepository,
    required this._secretStore,
    required this._pinHasher,
    required this._biometricAuthenticator,
    required this._clock,
  });

  static const String pinVerifierSecretKey = 'app_lock_pin_verifier';
  static const int minPinLength = 4;
  static const int maxPinLength = 8;
  static const int lockoutThreshold = 5;

  final AppLockConfigRepository _configRepository;
  final SecretStore _secretStore;
  final PinHasher _pinHasher;
  final BiometricAuthenticator _biometricAuthenticator;
  final Clock _clock;

  static bool isValidPinFormat(String pin) {
    return RegExp(r'^[0-9]{4,8}$').hasMatch(pin);
  }

  /// Progressive cooldown policy per ADR-0009:
  /// - Attempts 1–4: no cooldown
  /// - 5th consecutive failure: 30s
  /// - 6th consecutive failure: 1m
  /// - 7th+ consecutive failure: 5m
  static Duration? cooldownForFailedAttempts(int failedAttempts) {
    if (failedAttempts < lockoutThreshold) {
      return null;
    }
    if (failedAttempts == 5) {
      return const Duration(seconds: 30);
    }
    if (failedAttempts == 6) {
      return const Duration(minutes: 1);
    }
    return const Duration(minutes: 5);
  }

  Future<AppLockConfig> loadConfig() async {
    final existing = await _configRepository.load();
    if (existing != null) {
      return existing;
    }
    return AppLockConfig(updatedAt: _clock.now().toUtc());
  }

  Future<BiometricAvailability> checkBiometricAvailability() {
    return _biometricAuthenticator.checkAvailability();
  }

  /// Completes mandatory initial App Lock setup.
  Future<AppLockConfig> setupLock({
    required String pin,
    required String confirmPin,
    required bool enableBiometrics,
    required AppLockTimeout timeout,
  }) async {
    if (!isValidPinFormat(pin)) {
      throw const AppLockDomainException(AppLockErrorCode.invalidPinFormat);
    }
    if (pin != confirmPin) {
      throw const AppLockDomainException(AppLockErrorCode.pinMismatch);
    }

    var effectiveBiometric = false;
    if (enableBiometrics) {
      final availability = await _biometricAuthenticator.checkAvailability();
      effectiveBiometric = availability == BiometricAvailability.available;
    }

    final hashRecord = await _pinHasher.hashPin(pin);
    await _secretStore.write(
      pinVerifierSecretKey,
      jsonEncode(hashRecord.toJson()),
    );

    final config = AppLockConfig(
      isConfigured: true,
      biometricEnabled: effectiveBiometric,
      timeout: timeout,
      failedAttempts: 0,
      lockoutUntil: null,
      updatedAt: _clock.now().toUtc(),
    );
    await _configRepository.save(config);
    return config;
  }

  /// Verifies an entered PIN against the Argon2id verifier stored in
  /// [SecretStore], enforcing progressive cooldown on consecutive failures.
  Future<PinAttemptResult> verifyPin(String pin) async {
    final config = await loadConfig();
    if (!config.isConfigured) {
      return PinAttemptResult(
        succeeded: false,
        config: config,
        errorCode: AppLockErrorCode.notConfigured,
      );
    }

    final now = _clock.now().toUtc();
    final lockoutUntil = config.lockoutUntil;
    if (lockoutUntil != null && now.isBefore(lockoutUntil)) {
      return PinAttemptResult(
        succeeded: false,
        config: config,
        errorCode: AppLockErrorCode.lockedOut,
      );
    }

    final rawVerifier = await _secretStore.read(pinVerifierSecretKey);
    if (rawVerifier == null) {
      return PinAttemptResult(
        succeeded: false,
        config: config,
        errorCode: AppLockErrorCode.notConfigured,
      );
    }

    final record = PinHashRecord.fromJson(
      (jsonDecode(rawVerifier) as Map<Object?, Object?>)
          .cast<String, Object?>(),
    );
    final isMatch = await _pinHasher.verifyPin(pin, record);

    if (isMatch) {
      final reset = config.copyWith(
        failedAttempts: 0,
        clearLockoutUntil: true,
        updatedAt: now,
      );
      await _configRepository.save(reset);
      return PinAttemptResult(succeeded: true, config: reset);
    }

    final nextFailures = config.failedAttempts + 1;
    final cooldown = cooldownForFailedAttempts(nextFailures);
    final updated = config.copyWith(
      failedAttempts: nextFailures,
      lockoutUntil: cooldown == null ? null : now.add(cooldown),
      clearLockoutUntil: cooldown == null,
      updatedAt: now,
    );
    await _configRepository.save(updated);

    return PinAttemptResult(
      succeeded: false,
      config: updated,
      errorCode: cooldown == null
          ? AppLockErrorCode.incorrectPin
          : AppLockErrorCode.lockedOut,
    );
  }

  /// Attempts biometric unlock when enabled and available. Resets failed PIN
  /// counter on success.
  Future<({BiometricAuthResult result, AppLockConfig config})>
  authenticateWithBiometrics({required String localizedReason}) async {
    final config = await loadConfig();
    if (!config.isConfigured || !config.biometricEnabled) {
      return (result: BiometricAuthResult.unavailable, config: config);
    }

    final result = await _biometricAuthenticator.authenticate(
      localizedReason: localizedReason,
    );
    if (result == BiometricAuthResult.authenticated) {
      final reset = config.copyWith(
        failedAttempts: 0,
        clearLockoutUntil: true,
        updatedAt: _clock.now().toUtc(),
      );
      await _configRepository.save(reset);
      return (result: result, config: reset);
    }
    return (result: result, config: config);
  }

  /// Determines whether resuming from background requires re-authentication
  /// based on the configured [AppLockTimeout] and elapsed inactivity duration.
  bool shouldLockOnResume({
    required DateTime? lastBackgroundedAt,
    required AppLockConfig config,
  }) {
    if (!config.isConfigured || lastBackgroundedAt == null) {
      return false;
    }
    if (config.timeout == AppLockTimeout.immediately) {
      return true;
    }
    final elapsed = _clock.now().toUtc().difference(lastBackgroundedAt.toUtc());
    return elapsed >= config.timeout.duration;
  }

  Future<AppLockConfig> updateTimeout(AppLockTimeout timeout) async {
    final current = await loadConfig();
    final updated = current.copyWith(
      timeout: timeout,
      updatedAt: _clock.now().toUtc(),
    );
    await _configRepository.save(updated);
    return updated;
  }

  Future<AppLockConfig> setBiometricEnabled(bool enabled) async {
    final current = await loadConfig();
    var effectiveEnabled = false;
    if (enabled) {
      final availability = await _biometricAuthenticator.checkAvailability();
      if (availability != BiometricAvailability.available) {
        throw const AppLockDomainException(
          AppLockErrorCode.biometricsUnavailable,
        );
      }
      effectiveEnabled = true;
    }
    final updated = current.copyWith(
      biometricEnabled: effectiveEnabled,
      updatedAt: _clock.now().toUtc(),
    );
    await _configRepository.save(updated);
    return updated;
  }
}

class AppLockDomainException implements Exception {
  const AppLockDomainException(this.code);

  final AppLockErrorCode code;

  @override
  String toString() => 'AppLockDomainException(${code.name})';
}
