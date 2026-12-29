import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

import 'argon2_config.dart';

/// Persisted representation of an Argon2id-hashed App Lock PIN verifier.
///
/// Stored exclusively inside [SecretStore] — never plain SQLite or prefs.
class PinHashRecord {
  const PinHashRecord({
    this.algorithm = algorithmArgon2id,
    required this.saltBase64,
    required this.hashBase64,
    required this.config,
  });

  static const String algorithmArgon2id = 'argon2id';

  final String algorithm;
  final String saltBase64;
  final String hashBase64;
  final Argon2Config config;

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'algorithm': algorithm,
      'salt': saltBase64,
      'hash': hashBase64,
      'config': config.toJson(),
    };
  }

  factory PinHashRecord.fromJson(Map<String, Object?> json) {
    final algorithm = json['algorithm'];
    final salt = json['salt'];
    final hash = json['hash'];
    final rawConfig = json['config'];

    if (algorithm is! String ||
        algorithm != algorithmArgon2id ||
        salt is! String ||
        hash is! String ||
        rawConfig is! Map<Object?, Object?>) {
      throw const FormatException('Invalid PinHashRecord JSON');
    }

    return PinHashRecord(
      algorithm: algorithm,
      saltBase64: salt,
      hashBase64: hash,
      config: Argon2Config.fromJson(rawConfig.cast<String, Object?>()),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PinHashRecord &&
            other.algorithm == algorithm &&
            other.saltBase64 == saltBase64 &&
            other.hashBase64 == hashBase64 &&
            other.config == config);
  }

  @override
  int get hashCode => Object.hash(algorithm, saltBase64, hashBase64, config);
}

/// Hashes and verifies the mandatory App Lock fallback PIN using Argon2id and
/// constant-time byte comparison (ADR-0009).
class PinHasher {
  PinHasher({this.config = Argon2Config.owaspDefault, Random? random})
    : _random = random ?? Random.secure();

  static const int saltLengthBytes = 16;

  final Argon2Config config;
  final Random _random;

  Future<PinHashRecord> hashPin(String pin) async {
    final salt = List<int>.generate(
      saltLengthBytes,
      (_) => _random.nextInt(256),
    );
    final hashBytes = await _derive(pin, salt, config);
    return PinHashRecord(
      saltBase64: base64Encode(salt),
      hashBase64: base64Encode(hashBytes),
      config: config,
    );
  }

  Future<bool> verifyPin(String pin, PinHashRecord record) async {
    final salt = base64Decode(record.saltBase64);
    final expected = base64Decode(record.hashBase64);
    final actual = await _derive(pin, salt, record.config);
    return constantTimeEquals(actual, expected);
  }

  Future<List<int>> _derive(
    String pin,
    List<int> salt,
    Argon2Config params,
  ) async {
    final kdf = Argon2id(
      memory: params.memoryKib,
      iterations: params.iterations,
      parallelism: params.parallelism,
      hashLength: params.hashLength,
    );
    final derived = await kdf.deriveKey(
      secretKey: SecretKey(utf8.encode(pin)),
      nonce: salt,
    );
    return derived.extractBytes();
  }

  /// Constant-time comparison avoiding timing side channels on PIN checks.
  static bool constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) {
      return false;
    }
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
