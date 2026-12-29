import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_input_encoder.dart';

void main() {
  const encoder = TerminalInputEncoder();

  test('encodes toolbar escape sequences accurately', () {
    expect(encoder.encodeToolbarKey(TerminalToolbarKey.esc), '\x1b');
    expect(encoder.encodeToolbarKey(TerminalToolbarKey.tab), '\t');
    expect(encoder.encodeToolbarKey(TerminalToolbarKey.arrowUp), '\x1b[A');
    expect(encoder.encodeToolbarKey(TerminalToolbarKey.arrowDown), '\x1b[B');
    expect(encoder.encodeToolbarKey(TerminalToolbarKey.arrowLeft), '\x1b[D');
    expect(encoder.encodeToolbarKey(TerminalToolbarKey.arrowRight), '\x1b[C');
  });

  test(
    'applies armed Ctrl/Alt modifiers and requests reset after keypress',
    () {
      final ctrlC = encoder.encodeWithModifiers(
        'c',
        ctrlArmed: true,
        altArmed: false,
      );
      expect(ctrlC.payload, '\x03');
      expect(ctrlC.resetCtrl, isTrue);
      expect(ctrlC.resetAlt, isFalse);

      final ctrlD = encoder.encodeWithModifiers(
        'D',
        ctrlArmed: true,
        altArmed: false,
      );
      expect(ctrlD.payload, '\x04');

      final altX = encoder.encodeWithModifiers(
        'x',
        ctrlArmed: false,
        altArmed: true,
      );
      expect(altX.payload, '\x1bx');
      expect(altX.resetCtrl, isFalse);
      expect(altX.resetAlt, isTrue);

      final ctrlAltA = encoder.encodeWithModifiers(
        'a',
        ctrlArmed: true,
        altArmed: true,
      );
      expect(ctrlAltA.payload, '\x1b\x01');
      expect(ctrlAltA.resetCtrl, isTrue);
      expect(ctrlAltA.resetAlt, isTrue);
    },
  );

  test('encodes command submission and POSIX-escaped cd commands', () {
    expect(encoder.encodeCommandSubmission('ls -la'), 'ls -la\r');
    expect(
      encoder.encodeCdCommand("/var/www/my 'app'"),
      r"cd '/var/www/my '\''app'\'''"
      '\r',
    );
  });
}
