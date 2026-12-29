import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/security/secret_reveal_policy.dart';

import '../../helpers/fake_clock.dart';

void main() {
  test(
    'SecretRevealController defaults hidden and auto-hides after expiry',
    () {
      final clock = FakeClock();
      final controller = SecretRevealController(clock: clock);

      expect(controller.isRevealed, isFalse);

      controller.reveal();
      expect(controller.isRevealed, isTrue);

      clock.advance(const Duration(seconds: 14));
      expect(controller.isRevealed, isTrue);

      clock.advance(const Duration(seconds: 1));
      expect(controller.isRevealed, isFalse);

      expect(controller.toggle(), isTrue);
      expect(controller.toggle(), isFalse);
    },
  );
}
