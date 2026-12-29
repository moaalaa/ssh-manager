import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/connection_status.dart';
import 'package:ssh_manager/features/ssh/domain/host_fingerprint.dart';
import 'package:ssh_manager/features/ssh/domain/host_trust_verifier.dart';

import '../../../helpers/fake_clock.dart';

void main() {
  late AppDatabase db;
  late DriftTrustedHostRepository repository;
  late FakeClock clock;
  late HostTrustVerifier verifier;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftTrustedHostRepository(db);
    clock = FakeClock(DateTime.utc(2026, 12, 29, 12, 0, 0));
    verifier = HostTrustVerifier(repository: repository, clock: clock);
  });

  tearDown(() async {
    await db.close();
  });

  group('SSH enums & HostFingerprint serialization', () {
    test(
      'round-trip explicit stable enum string values and reject unknown',
      () {
        for (final value in AuthMethod.values) {
          expect(AuthMethod.fromValue(value.value), value);
        }
        for (final value in ConnectionStatus.values) {
          expect(ConnectionStatus.fromValue(value.value), value);
        }
        for (final value in HostTrustStatus.values) {
          expect(HostTrustStatus.fromValue(value.value), value);
        }
        expect(() => AuthMethod.fromValue('kerberos'), throwsFormatException);
        expect(() => ConnectionStatus.fromValue('idle'), throwsFormatException);
        expect(
          () => HostTrustStatus.fromValue('auto_trust'),
          throwsFormatException,
        );
      },
    );

    test('HostFingerprint JSON round-trips cleanly', () {
      final fp = HostFingerprint(
        host: 'server.example.com',
        port: 2222,
        keyType: 'ssh-ed25519',
        fingerprint: 'SHA256:abcdef',
        trustedAt: clock.now(),
        updatedAt: clock.now(),
      );
      expect(HostFingerprint.fromJson(fp.toJson()), fp);
    });
  });

  group('HostTrustVerifier', () {
    test('first connection -> trust -> match -> changed -> replace', () async {
      final first = await verifier.evaluate(
        host: 'Example.COM',
        port: 22,
        keyType: 'ssh-ed25519',
        fingerprint: 'SHA256:FIRST',
      );
      expect(first.status, HostTrustStatus.unknownFirstConnection);
      expect(first.existingTrusted, isNull);

      final saved = await verifier.trustHost(first);
      expect(saved.hostKey, 'example.com:22');

      final matched = await verifier.evaluate(
        host: 'example.com',
        port: 22,
        keyType: 'ssh-ed25519',
        fingerprint: 'SHA256:FIRST',
      );
      expect(matched.status, HostTrustStatus.trusted);
      expect(matched.isTrusted, isTrue);

      clock.advance(const Duration(hours: 2));
      final changed = await verifier.evaluate(
        host: 'example.com',
        port: 22,
        keyType: 'ssh-ed25519',
        fingerprint: 'SHA256:SECOND',
      );
      expect(changed.status, HostTrustStatus.mismatchChanged);
      expect(changed.isChanged, isTrue);
      expect(changed.existingTrusted?.fingerprint, 'SHA256:FIRST');

      // Replace trust explicitly.
      final replaced = await verifier.trustHost(changed);
      expect(replaced.fingerprint, 'SHA256:SECOND');
      expect(replaced.trustedAt, saved.trustedAt);
      expect(replaced.updatedAt.isAfter(saved.updatedAt), isTrue);

      await verifier.revokeTrust('example.com', 22);
      expect(await verifier.getTrusted('example.com', 22), isNull);
    });
  });
}
