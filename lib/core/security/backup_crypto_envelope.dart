import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

import 'argon2_config.dart';

/// Error categories for encrypted backup envelope decoding/decryption.
enum BackupCryptoErrorCode {
  unsupportedVersion('unsupported_version'),
  invalidFormat('invalid_format'),
  authenticationFailed('authentication_failed');

  const BackupCryptoErrorCode(this.value);

  final String value;
}

class BackupCryptoException implements Exception {
  const BackupCryptoException(this.code, this.message);

  final BackupCryptoErrorCode code;
  final String message;

  @override
  String toString() => 'BackupCryptoException(${code.value}): $message';
}

/// Versioned authenticated-encryption envelope for full encrypted backups
/// (Argon2id KDF + AES-256-GCM AEAD, ADR-0009).
class EncryptedBackupEnvelope {
  const EncryptedBackupEnvelope({
    this.formatVersion = currentFormatVersion,
    this.kdf = kdfArgon2id,
    this.cipher = cipherAes256Gcm,
    required this.argon2Config,
    required this.saltBase64,
    required this.nonceBase64,
    required this.ciphertextBase64,
    required this.macBase64,
  });

  static const int currentFormatVersion = 1;
  static const String kdfArgon2id = 'argon2id';
  static const String cipherAes256Gcm = 'aes-256-gcm';

  final int formatVersion;
  final String kdf;
  final String cipher;
  final Argon2Config argon2Config;
  final String saltBase64;
  final String nonceBase64;
  final String ciphertextBase64;
  final String macBase64;

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'formatVersion': formatVersion,
      'kdf': kdf,
      'cipher': cipher,
      'kdfParams': argon2Config.toJson(),
      'salt': saltBase64,
      'nonce': nonceBase64,
      'ciphertext': ciphertextBase64,
      'mac': macBase64,
    };
  }

  factory EncryptedBackupEnvelope.fromJson(Map<String, Object?> json) {
    final version = json['formatVersion'];
    if (version is! int) {
      throw const BackupCryptoException(
        BackupCryptoErrorCode.invalidFormat,
        'Missing or invalid formatVersion',
      );
    }
    if (version != currentFormatVersion) {
      throw BackupCryptoException(
        BackupCryptoErrorCode.unsupportedVersion,
        'Unsupported backup format version: $version',
      );
    }

    final kdf = json['kdf'];
    final cipher = json['cipher'];
    final rawParams = json['kdfParams'];
    final salt = json['salt'];
    final nonce = json['nonce'];
    final ciphertext = json['ciphertext'];
    final mac = json['mac'];

    if (kdf != kdfArgon2id ||
        cipher != cipherAes256Gcm ||
        rawParams is! Map<Object?, Object?> ||
        salt is! String ||
        nonce is! String ||
        ciphertext is! String ||
        mac is! String) {
      throw const BackupCryptoException(
        BackupCryptoErrorCode.invalidFormat,
        'Malformed encrypted backup envelope',
      );
    }

    try {
      final config = Argon2Config.fromJson(rawParams.cast<String, Object?>());
      base64Decode(salt);
      base64Decode(nonce);
      base64Decode(ciphertext);
      base64Decode(mac);

      return EncryptedBackupEnvelope(
        formatVersion: version,
        kdf: kdf as String,
        cipher: cipher as String,
        argon2Config: config,
        saltBase64: salt,
        nonceBase64: nonce,
        ciphertextBase64: ciphertext,
        macBase64: mac,
      );
    } on FormatException catch (error) {
      throw BackupCryptoException(
        BackupCryptoErrorCode.invalidFormat,
        'Invalid base64 or KDF parameters: ${error.message}',
      );
    }
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EncryptedBackupEnvelope &&
            other.formatVersion == formatVersion &&
            other.kdf == kdf &&
            other.cipher == cipher &&
            other.argon2Config == argon2Config &&
            other.saltBase64 == saltBase64 &&
            other.nonceBase64 == nonceBase64 &&
            other.ciphertextBase64 == ciphertextBase64 &&
            other.macBase64 == macBase64);
  }

  @override
  int get hashCode => Object.hash(
    formatVersion,
    kdf,
    cipher,
    argon2Config,
    saltBase64,
    nonceBase64,
    ciphertextBase64,
    macBase64,
  );
}

/// Cryptographic primitives for Stage 8 password-protected backups (ADR-0009).
class BackupCryptoService {
  BackupCryptoService({this.config = Argon2Config.owaspDefault, Random? random})
    : _random = random ?? Random.secure();

  static const int saltLengthBytes = 16;

  final Argon2Config config;
  final Random _random;
  final AesGcm _aesGcm = AesGcm.with256bits();

  Future<EncryptedBackupEnvelope> encrypt({
    required List<int> plaintext,
    required String password,
  }) async {
    final salt = List<int>.generate(
      saltLengthBytes,
      (_) => _random.nextInt(256),
    );
    final key = await _deriveKey(password, salt, config);
    final nonce = _aesGcm.newNonce();

    final secretBox = await _aesGcm.encrypt(
      plaintext,
      secretKey: key,
      nonce: nonce,
    );

    return EncryptedBackupEnvelope(
      argon2Config: config,
      saltBase64: base64Encode(salt),
      nonceBase64: base64Encode(secretBox.nonce),
      ciphertextBase64: base64Encode(secretBox.cipherText),
      macBase64: base64Encode(secretBox.mac.bytes),
    );
  }

  Future<List<int>> decrypt({
    required EncryptedBackupEnvelope envelope,
    required String password,
  }) async {
    if (envelope.formatVersion !=
        EncryptedBackupEnvelope.currentFormatVersion) {
      throw BackupCryptoException(
        BackupCryptoErrorCode.unsupportedVersion,
        'Unsupported backup format version: ${envelope.formatVersion}',
      );
    }

    final salt = base64Decode(envelope.saltBase64);
    final nonce = base64Decode(envelope.nonceBase64);
    final ciphertext = base64Decode(envelope.ciphertextBase64);
    final macBytes = base64Decode(envelope.macBase64);

    final key = await _deriveKey(password, salt, envelope.argon2Config);
    final secretBox = SecretBox(ciphertext, nonce: nonce, mac: Mac(macBytes));

    try {
      return await _aesGcm.decrypt(secretBox, secretKey: key);
    } on SecretBoxAuthenticationError {
      throw const BackupCryptoException(
        BackupCryptoErrorCode.authenticationFailed,
        'Incorrect backup password or corrupted backup data',
      );
    }
  }

  Future<SecretKey> _deriveKey(
    String password,
    List<int> salt,
    Argon2Config params,
  ) {
    final kdf = Argon2id(
      memory: params.memoryKib,
      iterations: params.iterations,
      parallelism: params.parallelism,
      hashLength: params.hashLength,
    );
    return kdf.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );
  }
}
