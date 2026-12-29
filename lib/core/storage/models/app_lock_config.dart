import 'app_lock_timeout.dart';

/// Immutable non-secret App Lock configuration persisted in Drift.
///
/// The Argon2id PIN verifier hash NEVER lives in this model or in SQLite — it
/// resides exclusively in platform `SecretStore` (ADR-0009).
class AppLockConfig {
  const AppLockConfig({
    this.isConfigured = false,
    this.biometricEnabled = false,
    this.timeout = AppLockTimeout.oneMinute,
    this.failedAttempts = 0,
    this.lockoutUntil,
    required this.updatedAt,
  });

  final bool isConfigured;
  final bool biometricEnabled;
  final AppLockTimeout timeout;
  final int failedAttempts;
  final DateTime? lockoutUntil;
  final DateTime updatedAt;

  AppLockConfig copyWith({
    bool? isConfigured,
    bool? biometricEnabled,
    AppLockTimeout? timeout,
    int? failedAttempts,
    DateTime? lockoutUntil,
    bool clearLockoutUntil = false,
    DateTime? updatedAt,
  }) {
    return AppLockConfig(
      isConfigured: isConfigured ?? this.isConfigured,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      timeout: timeout ?? this.timeout,
      failedAttempts: failedAttempts ?? this.failedAttempts,
      lockoutUntil: clearLockoutUntil
          ? null
          : (lockoutUntil ?? this.lockoutUntil),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'isConfigured': isConfigured,
      'biometricEnabled': biometricEnabled,
      'timeout': timeout.value,
      'failedAttempts': failedAttempts,
      'lockoutUntil': lockoutUntil?.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory AppLockConfig.fromJson(Map<String, Object?> json) {
    final isConfigured = json['isConfigured'];
    final biometricEnabled = json['biometricEnabled'];
    final timeout = json['timeout'];
    final failedAttempts = json['failedAttempts'];
    final lockoutUntil = json['lockoutUntil'];
    final updatedAt = json['updatedAt'];

    if (isConfigured is! bool ||
        biometricEnabled is! bool ||
        timeout is! String ||
        failedAttempts is! int ||
        (lockoutUntil != null && lockoutUntil is! String) ||
        updatedAt is! String) {
      throw const FormatException('Invalid AppLockConfig JSON field types');
    }

    return AppLockConfig(
      isConfigured: isConfigured,
      biometricEnabled: biometricEnabled,
      timeout: AppLockTimeout.fromValue(timeout),
      failedAttempts: failedAttempts,
      lockoutUntil: lockoutUntil == null
          ? null
          : DateTime.parse(lockoutUntil as String).toUtc(),
      updatedAt: DateTime.parse(updatedAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AppLockConfig &&
            other.isConfigured == isConfigured &&
            other.biometricEnabled == biometricEnabled &&
            other.timeout == timeout &&
            other.failedAttempts == failedAttempts &&
            other.lockoutUntil == lockoutUntil &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode => Object.hash(
    isConfigured,
    biometricEnabled,
    timeout,
    failedAttempts,
    lockoutUntil,
    updatedAt,
  );
}
