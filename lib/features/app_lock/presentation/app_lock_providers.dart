import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/redacting_logger.dart';
import '../../../core/security/argon2_config.dart';
import '../../../core/security/backup_crypto_envelope.dart';
import '../../../core/security/key_material_store.dart';
import '../../../core/security/pin_hasher.dart';
import '../../../core/security/screen_security_service.dart';
import '../../../core/security/secret_store.dart';
import '../../../core/security/secure_storage_secret_store.dart';
import '../../../core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import '../../../core/storage/app_lock_config_repository.dart';
import '../../../core/storage/drift_diagnostic_repository.dart';
import '../../../core/storage/models/app_lock_config.dart';
import '../../../core/storage/models/app_lock_timeout.dart';
import '../../../core/storage/ssh_key_metadata_repository.dart';
import '../../../core/time/clock.dart';
import '../data/local_auth_biometric_authenticator.dart';
import '../domain/app_lock_service.dart';
import '../domain/biometric_authenticator.dart';

enum AppLockStatus { needsSetup, locked, unlocked }

/// Immutable presentation state for mandatory App Lock.
class AppLockState {
  const AppLockState({
    required this.status,
    required this.config,
    required this.biometricAvailability,
    this.errorCode,
  });

  final AppLockStatus status;
  final AppLockConfig config;
  final BiometricAvailability biometricAvailability;
  final AppLockErrorCode? errorCode;

  bool get canUseBiometrics =>
      config.biometricEnabled &&
      biometricAvailability == BiometricAvailability.available;

  bool get requiresLockRoute => status != AppLockStatus.unlocked;

  AppLockState copyWith({
    AppLockStatus? status,
    AppLockConfig? config,
    BiometricAvailability? biometricAvailability,
    AppLockErrorCode? errorCode,
    bool clearError = false,
  }) {
    return AppLockState(
      status: status ?? this.status,
      config: config ?? this.config,
      biometricAvailability:
          biometricAvailability ?? this.biometricAvailability,
      errorCode: clearError ? null : (errorCode ?? this.errorCode),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AppLockState &&
            other.status == status &&
            other.config == config &&
            other.biometricAvailability == biometricAvailability &&
            other.errorCode == errorCode);
  }

  @override
  int get hashCode =>
      Object.hash(status, config, biometricAvailability, errorCode);
}

// --- Core infrastructure dependency providers (overridable in tests) ---

final clockProvider = Provider<Clock>((ref) => const SystemClock());

final secretRedactorProvider = Provider<SecretRedactor>(
  (ref) => SecretRedactor(),
);

final secretStoreProvider = Provider<SecretStore>(
  (ref) => SecureStorageSecretStore(),
);

final appPrivateDirectoryProvider = Provider<AppPrivateDirectoryProvider>(
  (ref) => const PathProviderKeysDirectory(),
);

final pinHasherProvider = Provider<PinHasher>(
  (ref) => PinHasher(config: Argon2Config.owaspDefault),
);

final backupCryptoServiceProvider = Provider<BackupCryptoService>(
  (ref) => BackupCryptoService(config: Argon2Config.owaspDefault),
);

final keyMaterialStoreProvider = Provider<KeyMaterialStore>((ref) {
  return KeyMaterialStore(
    secretStore: ref.watch(secretStoreProvider),
    directoryProvider: ref.watch(appPrivateDirectoryProvider),
  );
});

final screenSecurityServiceProvider = Provider<ScreenSecurityService>(
  (ref) => const MethodChannelScreenSecurityService(),
);

final screenSecurityCoordinatorProvider = Provider<ScreenSecurityCoordinator>(
  (ref) => ScreenSecurityCoordinator(ref.watch(screenSecurityServiceProvider)),
);

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.defaults();
  ref.onDispose(db.close);
  return db;
});

final appLockConfigRepositoryProvider = Provider<AppLockConfigRepository>(
  (ref) => DriftAppLockConfigRepository(ref.watch(appDatabaseProvider)),
);

final sshKeyMetadataRepositoryProvider = Provider<SshKeyMetadataRepository>(
  (ref) => DriftSshKeyMetadataRepository(ref.watch(appDatabaseProvider)),
);

final diagnosticRepositoryProvider = Provider<DiagnosticRepository>((ref) {
  return DriftDiagnosticRepository(
    database: ref.watch(appDatabaseProvider),
    redactor: ref.watch(secretRedactorProvider),
    clock: ref.watch(clockProvider),
  );
});

final biometricAuthenticatorProvider = Provider<BiometricAuthenticator>(
  (ref) => LocalAuthBiometricAuthenticator(),
);

final appLockServiceProvider = Provider<AppLockService>((ref) {
  return AppLockService(
    configRepository: ref.watch(appLockConfigRepositoryProvider),
    secretStore: ref.watch(secretStoreProvider),
    pinHasher: ref.watch(pinHasherProvider),
    biometricAuthenticator: ref.watch(biometricAuthenticatorProvider),
    clock: ref.watch(clockProvider),
  );
});

/// Optional preloaded lock state injected by `main.dart` or tests.
final initialAppLockStateProvider = Provider<AppLockState?>((ref) => null);

/// Bridges lock state changes to `go_router`'s `refreshListenable` without
/// recreating the `GoRouter` instance (ADR-0002).
class AppLockRouterRefreshNotifier extends ChangeNotifier {
  void notify() => notifyListeners();
}

final appLockRouterRefreshProvider = Provider<AppLockRouterRefreshNotifier>((
  ref,
) {
  final notifier = AppLockRouterRefreshNotifier();
  ref.onDispose(notifier.dispose);
  return notifier;
});

/// Coordinates mandatory App Lock UI state and lifecycle transitions.
class AppLockController extends AsyncNotifier<AppLockState> {
  DateTime? _lastBackgroundedAt;

  @override
  Future<AppLockState> build() async {
    final preloaded = ref.read(initialAppLockStateProvider);
    if (preloaded != null) {
      return preloaded;
    }
    final service = ref.read(appLockServiceProvider);
    final config = await service.loadConfig();
    final availability = await service.checkBiometricAvailability();
    return AppLockState(
      status: config.isConfigured
          ? AppLockStatus.locked
          : AppLockStatus.needsSetup,
      config: config,
      biometricAvailability: availability,
    );
  }

  void _emit(AppLockState next) {
    final previousRequiresLock = state.value?.requiresLockRoute;
    state = AsyncData<AppLockState>(next);
    if (previousRequiresLock != next.requiresLockRoute) {
      ref.read(appLockRouterRefreshProvider).notify();
    }
  }

  Future<bool> setupLock({
    required String pin,
    required String confirmPin,
    required bool enableBiometrics,
    required AppLockTimeout timeout,
  }) async {
    final current = state.value ?? await future;
    if (!ref.mounted) {
      return false;
    }
    try {
      final config = await ref
          .read(appLockServiceProvider)
          .setupLock(
            pin: pin,
            confirmPin: confirmPin,
            enableBiometrics: enableBiometrics,
            timeout: timeout,
          );
      if (!ref.mounted) {
        return false;
      }
      _lastBackgroundedAt = null;
      _emit(
        current.copyWith(
          status: AppLockStatus.unlocked,
          config: config,
          clearError: true,
        ),
      );
      return true;
    } on AppLockDomainException catch (error) {
      if (!ref.mounted) {
        return false;
      }
      _emit(current.copyWith(errorCode: error.code));
      return false;
    }
  }

  Future<bool> unlockWithPin(String pin) async {
    final current = state.value ?? await future;
    if (!ref.mounted) {
      return false;
    }
    final result = await ref.read(appLockServiceProvider).verifyPin(pin);
    if (!ref.mounted) {
      return false;
    }
    if (result.succeeded) {
      _lastBackgroundedAt = null;
      _emit(
        current.copyWith(
          status: AppLockStatus.unlocked,
          config: result.config,
          clearError: true,
        ),
      );
      return true;
    }
    _emit(current.copyWith(config: result.config, errorCode: result.errorCode));
    return false;
  }

  Future<bool> unlockWithBiometrics({required String localizedReason}) async {
    final current = state.value ?? await future;
    if (!ref.mounted) {
      return false;
    }
    final outcome = await ref
        .read(appLockServiceProvider)
        .authenticateWithBiometrics(localizedReason: localizedReason);
    if (!ref.mounted) {
      return false;
    }
    if (outcome.result == BiometricAuthResult.authenticated) {
      _lastBackgroundedAt = null;
      _emit(
        current.copyWith(
          status: AppLockStatus.unlocked,
          config: outcome.config,
          clearError: true,
        ),
      );
      return true;
    }
    if (outcome.result == BiometricAuthResult.cancelled) {
      _emit(current.copyWith(clearError: true));
      return false;
    }
    _emit(
      current.copyWith(
        config: outcome.config,
        errorCode: outcome.result == BiometricAuthResult.unavailable
            ? AppLockErrorCode.biometricsUnavailable
            : AppLockErrorCode.biometricsFailed,
      ),
    );
    return false;
  }

  void lockNow() {
    final current = state.value;
    if (current == null || !current.config.isConfigured) {
      return;
    }
    _lastBackgroundedAt = null;
    _emit(current.copyWith(status: AppLockStatus.locked, clearError: true));
  }

  void handleAppBackgrounded() {
    final current = state.value;
    if (current == null || current.status != AppLockStatus.unlocked) {
      return;
    }
    _lastBackgroundedAt ??= ref.read(clockProvider).now().toUtc();
  }

  void handleAppResumed() {
    final current = state.value;
    if (current == null || current.status != AppLockStatus.unlocked) {
      return;
    }
    final shouldLock = ref
        .read(appLockServiceProvider)
        .shouldLockOnResume(
          lastBackgroundedAt: _lastBackgroundedAt,
          config: current.config,
        );
    _lastBackgroundedAt = null;
    if (shouldLock) {
      _emit(current.copyWith(status: AppLockStatus.locked, clearError: true));
    }
  }

  Future<void> updateTimeout(AppLockTimeout timeout) async {
    final current = state.value ?? await future;
    if (!ref.mounted) {
      return;
    }
    final updated = await ref
        .read(appLockServiceProvider)
        .updateTimeout(timeout);
    if (!ref.mounted) {
      return;
    }
    _emit(current.copyWith(config: updated, clearError: true));
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    final current = state.value ?? await future;
    if (!ref.mounted) {
      return;
    }
    try {
      final updated = await ref
          .read(appLockServiceProvider)
          .setBiometricEnabled(enabled);
      if (!ref.mounted) {
        return;
      }
      _emit(current.copyWith(config: updated, clearError: true));
    } on AppLockDomainException catch (error) {
      if (!ref.mounted) {
        return;
      }
      _emit(current.copyWith(errorCode: error.code));
    }
  }
}

final appLockControllerProvider =
    AsyncNotifierProvider<AppLockController, AppLockState>(
      AppLockController.new,
    );
