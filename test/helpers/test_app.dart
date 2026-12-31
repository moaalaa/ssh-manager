import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/app.dart';
import 'package:ssh_manager/app/bootstrap/app_preferences_providers.dart';
import 'package:ssh_manager/app/navigation/app_router.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/app/theme/app_theme.dart';
import 'package:ssh_manager/core/feedback/app_haptics.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/security/argon2_config.dart';
import 'package:ssh_manager/core/security/key_material_store.dart';
import 'package:ssh_manager/core/security/pin_hasher.dart';
import 'package:ssh_manager/core/security/screen_security_service.dart';
import 'package:ssh_manager/core/security/secret_store.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/app_lock_config_repository.dart';
import 'package:ssh_manager/core/storage/models/app_lock_config.dart';
import 'package:ssh_manager/core/time/clock.dart';
import 'package:ssh_manager/features/app_lock/domain/app_lock_service.dart';
import 'package:ssh_manager/features/app_lock/domain/biometric_authenticator.dart';
import 'package:ssh_manager/features/app_lock/presentation/app_lock_providers.dart';
import 'package:ssh_manager/features/sessions/domain/background_session_bridge.dart';
import 'package:ssh_manager/features/sessions/presentation/sessions_providers.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';
import 'package:ssh_manager/features/ssh_keys/domain/device_file_picker.dart';
import 'package:ssh_manager/features/ssh_keys/presentation/ssh_keys_providers.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_pty_channel.dart';
import 'package:ssh_manager/features/terminal/presentation/terminal_providers.dart';
import 'package:ssh_manager/l10n/app_localizations.dart';

import 'fake_app_haptics.dart';
import 'fake_app_private_directory.dart';
import 'fake_background_session_bridge.dart';
import 'fake_biometric_authenticator.dart';
import 'fake_clock.dart';
import 'fake_device_file_picker.dart';
import 'fake_id_generator.dart';
import 'fake_screen_security_service.dart';
import 'fake_secret_store.dart';
import 'fake_ssh_transport.dart';
import 'fake_terminal_pty_transport.dart';
import 'in_memory_app_preferences_repository.dart';

/// Fast Argon2id parameters strictly for unit/widget tests.
const Argon2Config testArgon2Config = Argon2Config(
  memoryKib: 64,
  iterations: 1,
  parallelism: 1,
  hashLength: 32,
);

/// In-memory fake [AppLockConfigRepository] for fast widget tests.
class InMemoryAppLockConfigRepository implements AppLockConfigRepository {
  InMemoryAppLockConfigRepository([this._config]);

  AppLockConfig? _config;

  @override
  Future<AppLockConfig?> load() async => _config;

  @override
  Future<void> save(AppLockConfig config) async {
    _config = config;
  }
}

/// Pumps [SshManagerApp] with fake preferences storage, an in-memory Drift DB,
/// fake SSH transport / file picker, and an unlocked default App Lock state.
///
/// Set [enableLockRedirect] to `true` to exercise the real `goRouterProvider`
/// redirect gate and App Lock setup/unlock flows.
Future<InMemoryAppPreferencesRepository> pumpSshManagerApp(
  WidgetTester tester, {
  AppPreferences initialPreferences = const AppPreferences(),
  String initialLocation = AppRoutes.servers,
  Locale? deviceLocale,
  Brightness? platformBrightness,
  TextScaler? textScaler,
  bool? disableAnimations,
  AppLockState? initialAppLockState,
  AppDatabase? database,
  AppLockConfigRepository? lockConfigRepository,
  SecretStore? secretStore,
  AppPrivateDirectoryProvider? privateDirectoryProvider,
  BiometricAuthenticator? biometricAuthenticator,
  ScreenSecurityService? screenSecurityService,
  Clock? clock,
  AppLockService? appLockService,
  SshTransport? sshTransport,
  TerminalPtyTransport? terminalPtyTransport,
  BackgroundSessionBridge? backgroundSessionBridge,
  AppHaptics? appHaptics,
  DeviceFilePicker? deviceFilePicker,
  FakeIdGenerator? idGenerator,
  bool enableLockRedirect = false,
}) async {
  if (deviceLocale != null) {
    tester.platformDispatcher.localeTestValue = deviceLocale;
    tester.platformDispatcher.localesTestValue = <Locale>[deviceLocale];
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  }
  if (platformBrightness != null) {
    tester.platformDispatcher.platformBrightnessTestValue = platformBrightness;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
  }

  final effectiveClock = clock ?? FakeClock();
  final effectiveDb = database ?? AppDatabase(NativeDatabase.memory());
  if (database == null) {
    addTearDown(effectiveDb.close);
  }
  final effectiveSecretStore = secretStore ?? FakeSecretStore();
  late final AppPrivateDirectoryProvider effectiveDirProvider;
  if (privateDirectoryProvider != null) {
    effectiveDirProvider = privateDirectoryProvider;
  } else {
    final tempDir = Directory.systemTemp.createTempSync(
      'ssh_manager_app_test_',
    );
    addTearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });
    effectiveDirProvider = FakeAppPrivateDirectory(tempDir);
  }
  final effectiveBiometrics =
      biometricAuthenticator ?? FakeBiometricAuthenticator();
  final effectiveScreenSecurity =
      screenSecurityService ?? FakeScreenSecurityService();
  final effectiveLockConfigRepo =
      lockConfigRepository ?? InMemoryAppLockConfigRepository();
  final effectiveLockService =
      appLockService ??
      AppLockService(
        configRepository: effectiveLockConfigRepo,
        secretStore: effectiveSecretStore,
        pinHasher: PinHasher(config: testArgon2Config),
        biometricAuthenticator: effectiveBiometrics,
        clock: effectiveClock,
      );
  final effectiveLockState =
      initialAppLockState ??
      AppLockState(
        status: AppLockStatus.unlocked,
        config: AppLockConfig(
          isConfigured: true,
          updatedAt: effectiveClock.now(),
        ),
        biometricAvailability: BiometricAvailability.available,
      );
  final effectiveTransport = sshTransport ?? FakeSshTransport();
  final effectivePtyTransport =
      terminalPtyTransport ?? FakeTerminalPtyTransport();
  final effectiveBgBridge =
      backgroundSessionBridge ?? FakeBackgroundSessionBridge();
  final effectiveHaptics = appHaptics ?? FakeAppHaptics();
  final effectivePicker = deviceFilePicker ?? FakeDeviceFilePicker();
  final effectiveIdGen = idGenerator ?? FakeIdGenerator();

  final repository = InMemoryAppPreferencesRepository(
    initial: initialPreferences,
  );

  final overrides = [
    appPreferencesRepositoryProvider.overrideWithValue(repository),
    initialAppPreferencesProvider.overrideWithValue(initialPreferences),
    appDatabaseProvider.overrideWithValue(effectiveDb),
    clockProvider.overrideWithValue(effectiveClock),
    secretStoreProvider.overrideWithValue(effectiveSecretStore),
    appPrivateDirectoryProvider.overrideWithValue(effectiveDirProvider),
    biometricAuthenticatorProvider.overrideWithValue(effectiveBiometrics),
    screenSecurityServiceProvider.overrideWithValue(effectiveScreenSecurity),
    appLockConfigRepositoryProvider.overrideWithValue(effectiveLockConfigRepo),
    appLockServiceProvider.overrideWithValue(effectiveLockService),
    initialAppLockStateProvider.overrideWithValue(effectiveLockState),
    sshTransportProvider.overrideWithValue(effectiveTransport),
    terminalPtyTransportProvider.overrideWithValue(effectivePtyTransport),
    backgroundSessionBridgeProvider.overrideWithValue(effectiveBgBridge),
    appHapticsProvider.overrideWithValue(effectiveHaptics),
    deviceFilePickerProvider.overrideWithValue(effectivePicker),
    idGeneratorProvider.overrideWithValue(effectiveIdGen),
  ];

  if (!enableLockRedirect) {
    final router = createAppRouter(initialLocation: initialLocation);
    addTearDown(router.dispose);
    overrides.add(goRouterProvider.overrideWithValue(router));
  }

  Widget app = const SshManagerApp();
  if (textScaler != null || disableAnimations != null) {
    final baseData = MediaQueryData.fromView(tester.view)
        .copyWith(textScaler: textScaler, disableAnimations: disableAnimations);
    app = MediaQuery(data: baseData, child: app);
  }

  await tester.pumpWidget(ProviderScope(overrides: overrides, child: app));
  await tester.pumpAndSettle();
  return repository;
}

/// Pumps an isolated widget inside a themed, localized `MaterialApp` shell
/// for focused design-system component tests.
Future<void> pumpThemedWidget(
  WidgetTester tester,
  Widget child, {
  Brightness brightness = Brightness.dark,
  Locale locale = const Locale('en'),
  TextScaler? textScaler,
  bool disableAnimations = false,
  bool settle = true,
}) async {
  final baseData = MediaQueryData.fromView(tester.view)
      .copyWith(textScaler: textScaler, disableAnimations: disableAnimations);

  await tester.pumpWidget(
    MediaQuery(
      data: baseData,
      child: MaterialApp(
        theme: brightness == Brightness.dark
            ? AppTheme.dark()
            : AppTheme.light(),
        locale: locale,
        supportedLocales: const <Locale>[Locale('en'), Locale('ar')],
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: Scaffold(body: Center(child: child)),
      ),
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}
