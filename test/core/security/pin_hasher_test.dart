import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/security/argon2_config.dart';
import 'package:ssh_manager/core/security/pin_hasher.dart';

import '../../helpers/test_app.dart';

void main() {
  group('PinHasher (Argon2id)', () {
    test('owaspDefault matches memory-hard baseline', () {
      expect(Argon2Config.owaspDefault.memoryKib, greaterThanOrEqualTo(19456));
      expect(Argon2Config.owaspDefault.iterations, greaterThanOrEqualTo(2));
      expect(Argon2Config.owaspDefault.hashLength, 32);
    });

    test('hashes PIN with random salt and verifies accurately', () async {
      final hasher = PinHasher(config: testArgon2Config);
      final recordA = await hasher.hashPin('482910');
      final recordB = await hasher.hashPin('482910');

      expect(recordA.saltBase64, isNot(recordB.saltBase64));
      expect(recordA.hashBase64, isNot(recordB.hashBase64));
      expect(await hasher.verifyPin('482910', recordA), isTrue);
      expect(await hasher.verifyPin('000000', recordA), isFalse);
      expect(PinHashRecord.fromJson(recordA.toJson()), recordA);
    });

    test('constantTimeEquals compares equal and unequal byte arrays', () {
      expect(
        PinHasher.constantTimeEquals(<int>[1, 2, 3], <int>[1, 2, 3]),
        isTrue,
      );
      expect(
        PinHasher.constantTimeEquals(<int>[1, 2, 3], <int>[1, 2, 4]),
        isFalse,
      );
      expect(
        PinHasher.constantTimeEquals(<int>[1, 2], <int>[1, 2, 3]),
        isFalse,
      );
    });
  });
}
