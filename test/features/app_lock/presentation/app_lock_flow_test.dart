import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/app/shell/servers_shell_view.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/security/pin_hasher.dart';
import 'package:ssh_manager/core/storage/models/app_lock_config.dart';
import 'package:ssh_manager/core/storage/models/app_lock_timeout.dart';
import 'package:ssh_manager/features/app_lock/domain/app_lock_service.dart';
import 'package:ssh_manager/features/app_lock/domain/biometric_authenticator.dart';
import 'package:ssh_manager/features/app_lock/presentation/app_lock_providers.dart';
import 'package:ssh_manager/features/app_lock/presentation/app_lock_screen.dart';
import 'package:ssh_manager/features/app_lock/presentation/app_lock_setup_screen.dart';

import '../../../helpers/fake_biometric_authenticator.dart';
import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_screen_security_service.dart';
import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets(
    'mandatory setup redirects /servers to /lock, enables FLAG_SECURE only on /lock, and unlocks to /servers',
    (tester) async {
      final clock = FakeClock();
      final secretStore = FakeSecretStore();
      final screenSecurity = FakeScreenSecurityService();
      final lockRepo = InMemoryAppLockConfigRepository();
      final biometrics = FakeBiometricAuthenticator();

      await pumpSshManagerApp(
        tester,
        initialLocation: AppRoutes.servers,
        enableLockRedirect: true,
        clock: clock,
        secretStore: secretStore,
        lockConfigRepository: lockRepo,
        biometricAuthenticator: biometrics,
        screenSecurityService: screenSecurity,
        initialAppLockState: AppLockState(
          status: AppLockStatus.needsSetup,
          config: AppLockConfig(updatedAt: clock.now()),
          biometricAvailability: BiometricAvailability.available,
        ),
      );

      expect(find.byType(AppLockSetupScreen), findsOneWidget);
      expect(screenSecurity.isEnabled, isTrue);

      await tester.enterText(
        find.byKey(const Key('app_lock_setup_pin_field')),
        '123456',
      );
      await tester.enterText(
        find.byKey(const Key('app_lock_setup_confirm_pin_field')),
        '123456',
      );
      final submitBtn = find.byKey(const Key('app_lock_setup_submit_button'));
      await tester.scrollUntilVisible(
        submitBtn,
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(find.byType(ServersShellView), findsOneWidget);
      expect(screenSecurity.isEnabled, isFalse);
      expect(
        secretStore.values[AppLockService.pinVerifierSecretKey],
        isNotNull,
      );
    },
  );

  testWidgets(
    'unlock screen supports biometric unlock and 5-failure cooldown UI',
    (tester) async {
      final clock = FakeClock();
      final secretStore = FakeSecretStore();
      final screenSecurity = FakeScreenSecurityService();
      final lockRepo = InMemoryAppLockConfigRepository();
      final biometrics = FakeBiometricAuthenticator(
        nextResult: BiometricAuthResult.failed,
      );
      final service = AppLockService(
        configRepository: lockRepo,
        secretStore: secretStore,
        pinHasher: PinHasher(config: testArgon2Config),
        biometricAuthenticator: biometrics,
        clock: clock,
      );
      final config = await service.setupLock(
        pin: '2580',
        confirmPin: '2580',
        enableBiometrics: true,
        timeout: AppLockTimeout.immediately,
      );

      await pumpSshManagerApp(
        tester,
        initialLocation: AppRoutes.servers,
        enableLockRedirect: true,
        clock: clock,
        secretStore: secretStore,
        lockConfigRepository: lockRepo,
        biometricAuthenticator: biometrics,
        screenSecurityService: screenSecurity,
        appLockService: service,
        initialAppLockState: AppLockState(
          status: AppLockStatus.locked,
          config: config,
          biometricAvailability: BiometricAvailability.available,
        ),
      );

      expect(find.byType(AppLockScreen), findsOneWidget);
      expect(screenSecurity.isEnabled, isTrue);

      // 5 wrong PIN attempts trigger cooldown error.
      for (var i = 0; i < 5; i++) {
        await tester.enterText(
          find.byKey(const Key('app_lock_unlock_pin_field')),
          '0000',
        );
        await tester.tap(find.byKey(const Key('app_lock_unlock_pin_button')));
        await tester.pumpAndSettle();
      }
      expect(find.textContaining('30 seconds'), findsOneWidget);

      // Biometric success bypasses PIN input and unlocks cleanly.
      biometrics.nextResult = BiometricAuthResult.authenticated;
      await tester.tap(find.byKey(const Key('app_lock_biometric_button')));
      await tester.pumpAndSettle();

      expect(find.byType(ServersShellView), findsOneWidget);
      expect(screenSecurity.isEnabled, isFalse);
    },
  );

  testWidgets('renders App Lock setup in Arabic RTL cleanly', (tester) async {
    final clock = FakeClock();
    await pumpSshManagerApp(
      tester,
      initialPreferences: const AppPreferences(locale: AppLocale.arabic),
      enableLockRedirect: true,
      clock: clock,
      initialAppLockState: AppLockState(
        status: AppLockStatus.needsSetup,
        config: AppLockConfig(updatedAt: clock.now()),
        biometricAvailability: BiometricAvailability.unavailable,
      ),
    );

    expect(find.text('إعداد قفل التطبيق'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('إعداد قفل التطبيق'))),
      TextDirection.rtl,
    );
  });
}
