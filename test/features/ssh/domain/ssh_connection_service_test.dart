import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/logging/redacting_logger.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/drift_diagnostic_repository.dart';
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/host_fingerprint.dart';
import 'package:ssh_manager/features/ssh/domain/host_trust_verifier.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_connection_service.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_ssh_transport.dart';

void main() {
  late AppDatabase db;
  late FakeClock clock;
  late FakeSshTransport transport;
  late HostTrustVerifier trustVerifier;
  late DriftDiagnosticRepository diagnostics;
  late SshConnectionService service;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    clock = FakeClock(DateTime.utc(2026, 12, 29, 12, 0, 0));
    transport = FakeSshTransport(
      presentedHostKeyType: 'ssh-ed25519',
      presentedFingerprint: 'SHA256:FIRSTKEY',
    );
    trustVerifier = HostTrustVerifier(
      repository: DriftTrustedHostRepository(db),
      clock: clock,
    );
    diagnostics = DriftDiagnosticRepository(
      database: db,
      redactor: SecretRedactor(),
      clock: clock,
    );
    service = SshConnectionService(
      transport: transport,
      trustVerifier: trustVerifier,
      diagnostics: diagnostics,
      redactor: SecretRedactor(),
    );
  });

  tearDown(() async {
    await db.close();
  });

  const request = SshConnectionRequest(
    host: 'app.example.com',
    port: 22,
    username: 'deploy',
    authMethod: AuthMethod.password,
    password: 'SuperSecretPassword!99',
  );

  test(
    'redacts password and passphrase in SshConnectionRequest.toString()',
    () {
      const keyReq = SshConnectionRequest(
        host: 'app.example.com',
        port: 22,
        username: 'deploy',
        authMethod: AuthMethod.privateKey,
        passphrase: 'MySecretPassphrase!42',
      );
      expect(request.toString(), isNot(contains('SuperSecretPassword!99')));
      expect(keyReq.toString(), isNot(contains('MySecretPassphrase!42')));
    },
  );

  test(
    'first connection aborts with hostUntrusted, trustAndRetest succeeds',
    () async {
      final first = await service.testConnection(request);
      expect(first.isSuccess, isFalse);
      expect(first.failureKind, SshTestFailureKind.hostUntrusted);
      expect(
        first.hostTrustDecision?.status,
        HostTrustStatus.unknownFirstConnection,
      );

      final retest = await service.trustAndRetest(
        request,
        first.hostTrustDecision!,
      );
      expect(retest.isSuccess, isTrue);
    },
  );

  test(
    'changed host fingerprint hard-blocks connection until explicit replace',
    () async {
      await trustVerifier.trustHost(
        const HostTrustDecision(
          status: HostTrustStatus.unknownFirstConnection,
          host: 'app.example.com',
          port: 22,
          presentedKeyType: 'ssh-ed25519',
          presentedFingerprint: 'SHA256:FIRSTKEY',
        ),
      );

      transport.presentedFingerprint = 'SHA256:TAMPEREDKEY';
      final blocked = await service.testConnection(request);
      expect(blocked.isSuccess, isFalse);
      expect(blocked.failureKind, SshTestFailureKind.hostFingerprintChanged);
      expect(blocked.hostTrustDecision?.isChanged, isTrue);
      expect(
        blocked.hostTrustDecision?.existingTrusted?.fingerprint,
        'SHA256:FIRSTKEY',
      );
      expect(
        blocked.hostTrustDecision?.presentedFingerprint,
        'SHA256:TAMPEREDKEY',
      );
    },
  );

  test(
    'redacts secrets from returned error detail and DiagnosticEntries',
    () async {
      await trustVerifier.trustHost(
        const HostTrustDecision(
          status: HostTrustStatus.unknownFirstConnection,
          host: 'app.example.com',
          port: 22,
          presentedKeyType: 'ssh-ed25519',
          presentedFingerprint: 'SHA256:FIRSTKEY',
        ),
      );

      transport.nextTestResult = const SshTestResult.failure(
        failureKind: SshTestFailureKind.authenticationFailed,
        sanitizedDetail: 'Auth failed for SuperSecretPassword!99',
      );

      final result = await service.testConnection(request);
      expect(result.isSuccess, isFalse);
      expect(result.sanitizedDetail, isNot(contains('SuperSecretPassword!99')));
      expect(result.sanitizedDetail, contains('[REDACTED]'));

      final entries = await diagnostics.listRecent();
      expect(entries, hasLength(1));
      expect(entries.single.message, isNot(contains('SuperSecretPassword!99')));
    },
  );
}
