import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/security/pin_hasher.dart';
import 'package:ssh_manager/core/storage/models/app_lock_timeout.dart';
import 'package:ssh_manager/features/app_lock/domain/app_lock_service.dart';
import 'package:ssh_manager/features/app_lock/domain/biometric_authenticator.dart';

import '../../../helpers/fake_biometric_authenticator.dart';
import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/test_app.dart';

void main() {
  late FakeClock clock;
  late FakeSecretStore secretStore;
  late FakeBiometricAuthenticator biometrics;
  late InMemoryAppLockConfigRepository configRepo;
  late AppLockService service;

  setUp(() {
    clock = FakeClock(DateTime.utc(2026, 12, 29, 10, 0, 0));
    secretStore = FakeSecretStore();
    biometrics = FakeBiometricAuthenticator();
    configRepo = InMemoryAppLockConfigRepository();
    service = AppLockService(
      configRepository: configRepo,
      secretStore: secretStore,
      pinHasher: PinHasher(config: testArgon2Config),
      biometricAuthenticator: biometrics,
      clock: clock,
    );
  });

  group('PIN validation & setup', () {
    test('rejects invalid PIN format and mismatched confirm PIN', () async {
      await expectLater(
        () => service.setupLock(
          pin: '12',
          confirmPin: '12',
          enableBiometrics: true,
          timeout: AppLockTimeout.oneMinute,
        ),
        throwsA(
          isA<AppLockDomainException>().having(
            (e) => e.code,
            'code',
            AppLockErrorCode.invalidPinFormat,
          ),
        ),
      );
      await expectLater(
        () => service.setupLock(
          pin: '123456',
          confirmPin: '654321',
          enableBiometrics: true,
          timeout: AppLockTimeout.oneMinute,
        ),
        throwsA(
          isA<AppLockDomainException>().having(
            (e) => e.code,
            'code',
            AppLockErrorCode.pinMismatch,
          ),
        ),
      );
    });

    test(
      'hashes PIN into SecretStore and disables biometrics when unavailable',
      () async {
        biometrics.availability = BiometricAvailability.unavailable;
        final config = await service.setupLock(
          pin: '246810',
          confirmPin: '246810',
          enableBiometrics: true,
          timeout: AppLockTimeout.thirtySeconds,
        );

        expect(config.isConfigured, isTrue);
        expect(config.biometricEnabled, isFalse);
        final stored = secretStore.values[AppLockService.pinVerifierSecretKey];
        expect(stored, isNotNull);
        expect(stored, isNot(contains('246810')));
      },
    );
  });

  group('Progressive cooldown & no auto-wipe', () {
    test('applies 30s -> 1m -> 5m cooldown starting at 5th failure and resets on success', () async {
      await service.setupLock(
        pin: '135790',
        confirmPin: '135790',
        enableBiometrics: true,
        timeout: AppLockTimeout.oneMinute,
      );

      for (var attempt = 1; attempt <= 4; attempt++) {
        final result = await service.verifyPin('999999');
        expect(result.succeeded, isFalse);
        expect(result.errorCode, AppLockErrorCode.incorrectPin);
        expect(result.config.lockoutUntil, isNull);
      }

      // 5th failure -> 30s cooldown
      final fifth = await service.verifyPin('999999');
      expect(fifth.errorCode, AppLockErrorCode.lockedOut);
      expect(
        fifth.config.lockoutUntil,
        clock.now().add(const Duration(seconds: 30)),
      );

      // Even correct PIN is blocked while cooldown is active.
      final blocked = await service.verifyPin('135790');
      expect(blocked.succeeded, isFalse);
      expect(blocked.errorCode, AppLockErrorCode.lockedOut);

      // After 30s, 6th failure -> 1m cooldown
      clock.advance(const Duration(seconds: 30));
      final sixth = await service.verifyPin('999999');
      expect(sixth.config.failedAttempts, 6);
      expect(
        sixth.config.lockoutUntil,
        clock.now().add(const Duration(minutes: 1)),
      );

      // After 1m, 7th failure -> 5m cooldown (never auto-wipes verifier)
      clock.advance(const Duration(minutes: 1));
      final seventh = await service.verifyPin('999999');
      expect(seventh.config.failedAttempts, 7);
      expect(
        seventh.config.lockoutUntil,
        clock.now().add(const Duration(minutes: 5)),
      );
      expect(
        secretStore.values.containsKey(AppLockService.pinVerifierSecretKey),
        isTrue,
      );

      // After 5m, valid PIN unlocks and resets failed counter.
      clock.advance(const Duration(minutes: 5));
      final ok = await service.verifyPin('135790');
      expect(ok.succeeded, isTrue);
      expect(ok.config.failedAttempts, 0);
      expect(ok.config.lockoutUntil, isNull);
    });
  });

  group('Biometrics & timeout evaluation', () {
    test('biometric success unlocks and resets failures', () async {
      await service.setupLock(
        pin: '112233',
        confirmPin: '112233',
        enableBiometrics: true,
        timeout: AppLockTimeout.oneMinute,
      );
      await service.verifyPin('000000');
      biometrics.nextResult = BiometricAuthResult.authenticated;

      final outcome = await service.authenticateWithBiometrics(
        localizedReason: 'Unlock',
      );
      expect(outcome.result, BiometricAuthResult.authenticated);
      expect(outcome.config.failedAttempts, 0);
    });

    test(
      'shouldLockOnResume enforces all 5 predefined inactivity timeouts',
      () async {
        final base = clock.now();
        for (final timeout in AppLockTimeout.values) {
          final config = (await service.setupLock(
            pin: '1234',
            confirmPin: '1234',
            enableBiometrics: false,
            timeout: timeout,
          ));
          if (timeout == AppLockTimeout.immediately) {
            expect(
              service.shouldLockOnResume(
                lastBackgroundedAt: base,
                config: config,
              ),
              isTrue,
            );
          } else {
            clock.set(base.add(timeout.duration - const Duration(seconds: 1)));
            expect(
              service.shouldLockOnResume(
                lastBackgroundedAt: base,
                config: config,
              ),
              isFalse,
            );
            clock.set(base.add(timeout.duration));
            expect(
              service.shouldLockOnResume(
                lastBackgroundedAt: base,
                config: config,
              ),
              isTrue,
            );
          }
          clock.set(base);
        }
      },
    );
  });
}
