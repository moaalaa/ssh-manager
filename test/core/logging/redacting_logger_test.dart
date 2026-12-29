import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/logging/redacting_logger.dart';

void main() {
  group('LogLevel & DiagnosticEntry', () {
    test('round-trips enum values and rejects unknown values', () {
      for (final level in LogLevel.values) {
        expect(LogLevel.fromValue(level.value), level);
      }
      expect(() => LogLevel.fromValue('fatal'), throwsFormatException);
    });

    test('DiagnosticEntry JSON round-trips cleanly', () {
      final entry = DiagnosticEntry(
        id: '1',
        level: LogLevel.warning,
        category: 'ssh',
        message: 'Connection reset',
        createdAt: DateTime.utc(2026, 12, 29, 12, 0, 0),
      );
      expect(DiagnosticEntry.fromJson(entry.toJson()), entry);
    });
  });

  group('SecretRedactor', () {
    test(
      'scrubs PEM keys, credentials, bearer tokens, and registered literals',
      () {
        final redactor = SecretRedactor(<String>['ExactSecretToken99']);
        const sample = '''
Connecting with password=SuperSecretPassword passphrase:MyPhrase pin=123456
Authorization: Bearer abc.def.ghi
Custom: ExactSecretToken99
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmU=
-----END OPENSSH PRIVATE KEY-----
''';

        final redacted = redactor.redact(sample);
        expect(redacted, isNot(contains('SuperSecretPassword')));
        expect(redacted, isNot(contains('MyPhrase')));
        expect(redacted, isNot(contains('123456')));
        expect(redacted, isNot(contains('abc.def.ghi')));
        expect(redacted, isNot(contains('ExactSecretToken99')));
        expect(redacted, isNot(contains('b3BlbnNzaC1rZXktdjEAAAAABG5vbmU=')));
        expect(redacted, contains('[REDACTED]'));
        expect(redacted, contains('[REDACTED_PRIVATE_KEY]'));
      },
    );
  });
}
