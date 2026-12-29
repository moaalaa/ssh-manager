import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/security/backup_crypto_envelope.dart';

import '../../helpers/test_app.dart';

void main() {
  group('BackupCryptoService (Argon2id + AES-256-GCM)', () {
    final service = BackupCryptoService(config: testArgon2Config);

    test('encrypts and decrypts payload round-trip cleanly', () async {
      final plaintext = utf8.encode('{"servers":[{"name":"prod"}]}');
      final envelope = await service.encrypt(
        plaintext: plaintext,
        password: 'StrongBackupPassword!2026',
      );

      final decodedEnvelope = EncryptedBackupEnvelope.fromJson(
        envelope.toJson(),
      );
      expect(decodedEnvelope, envelope);
      expect(envelope.toJson()['kdf'], 'argon2id');
      expect(envelope.toJson()['cipher'], 'aes-256-gcm');

      final decrypted = await service.decrypt(
        envelope: decodedEnvelope,
        password: 'StrongBackupPassword!2026',
      );
      expect(utf8.decode(decrypted), '{"servers":[{"name":"prod"}]}');
    });

    test('rejects wrong password with authenticationFailed', () async {
      final envelope = await service.encrypt(
        plaintext: utf8.encode('secret-backup-data'),
        password: 'correct-password',
      );

      await expectLater(
        () => service.decrypt(envelope: envelope, password: 'wrong-password'),
        throwsA(
          isA<BackupCryptoException>().having(
            (e) => e.code,
            'code',
            BackupCryptoErrorCode.authenticationFailed,
          ),
        ),
      );
    });

    test('rejects tampered ciphertext and tampered MAC', () async {
      final envelope = await service.encrypt(
        plaintext: utf8.encode('secret-backup-data'),
        password: 'correct-password',
      );

      final cipherBytes = base64Decode(envelope.ciphertextBase64);
      cipherBytes[0] ^= 0xFF;
      final tamperedCipher = EncryptedBackupEnvelope(
        argon2Config: envelope.argon2Config,
        saltBase64: envelope.saltBase64,
        nonceBase64: envelope.nonceBase64,
        ciphertextBase64: base64Encode(cipherBytes),
        macBase64: envelope.macBase64,
      );

      await expectLater(
        () => service.decrypt(
          envelope: tamperedCipher,
          password: 'correct-password',
        ),
        throwsA(
          isA<BackupCryptoException>().having(
            (e) => e.code,
            'code',
            BackupCryptoErrorCode.authenticationFailed,
          ),
        ),
      );
    });

    test('rejects unsupported format version and malformed JSON', () {
      expect(
        () => EncryptedBackupEnvelope.fromJson(const <String, Object?>{
          'formatVersion': 99,
        }),
        throwsA(
          isA<BackupCryptoException>().having(
            (e) => e.code,
            'code',
            BackupCryptoErrorCode.unsupportedVersion,
          ),
        ),
      );
      expect(
        () => EncryptedBackupEnvelope.fromJson(const <String, Object?>{
          'formatVersion': 'bad',
        }),
        throwsA(
          isA<BackupCryptoException>().having(
            (e) => e.code,
            'code',
            BackupCryptoErrorCode.invalidFormat,
          ),
        ),
      );
    });
  });
}
