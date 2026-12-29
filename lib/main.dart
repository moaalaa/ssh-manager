import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/bootstrap/app_preferences_providers.dart';
import 'app/preferences/shared_preferences_app_preferences_repository.dart';
import 'core/security/argon2_config.dart';
import 'core/security/pin_hasher.dart';
import 'core/security/secure_storage_secret_store.dart';
import 'core/storage/app_database.dart';
import 'core/storage/app_lock_config_repository.dart';
import 'core/time/clock.dart';
import 'features/app_lock/data/local_auth_biometric_authenticator.dart';
import 'features/app_lock/domain/app_lock_service.dart';
import 'features/app_lock/presentation/app_lock_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final preferencesRepository = SharedPreferencesAppPreferencesRepository(
    preferences: sharedPreferences,
  );
  final initialPreferences = await preferencesRepository.load();

  final database = AppDatabase.defaults();
  final secretStore = SecureStorageSecretStore();
  final biometricAuthenticator = LocalAuthBiometricAuthenticator();
  const clock = SystemClock();
  final appLockService = AppLockService(
    configRepository: DriftAppLockConfigRepository(database),
    secretStore: secretStore,
    pinHasher: PinHasher(config: Argon2Config.owaspDefault),
    biometricAuthenticator: biometricAuthenticator,
    clock: clock,
  );
  final lockConfig = await appLockService.loadConfig();
  final biometricAvailability = await appLockService
      .checkBiometricAvailability();
  final initialLockState = AppLockState(
    status: lockConfig.isConfigured
        ? AppLockStatus.locked
        : AppLockStatus.needsSetup,
    config: lockConfig,
    biometricAvailability: biometricAvailability,
  );

  runApp(
    ProviderScope(
      overrides: [
        appPreferencesRepositoryProvider.overrideWithValue(
          preferencesRepository,
        ),
        initialAppPreferencesProvider.overrideWithValue(initialPreferences),
        appDatabaseProvider.overrideWithValue(database),
        secretStoreProvider.overrideWithValue(secretStore),
        biometricAuthenticatorProvider.overrideWithValue(
          biometricAuthenticator,
        ),
        clockProvider.overrideWithValue(clock),
        initialAppLockStateProvider.overrideWithValue(initialLockState),
      ],
      child: const SshManagerApp(),
    ),
  );
}
