import '../../security/key_material_store.dart';

/// Supported SSH private key algorithm families (metadata only).
///
/// Persisted exclusively by explicit stable string [value] — never `.index`.
enum SshKeyType {
  ed25519('ed25519'),
  rsa('rsa'),
  ecdsa('ecdsa'),
  unknown('unknown');

  const SshKeyType(this.value);

  final String value;

  static SshKeyType fromValue(String value) {
    return SshKeyType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => throw FormatException('Unknown SshKeyType: $value'),
    );
  }
}

/// Non-sensitive metadata for a shared SSH Key Library record.
///
/// Private key material and passphrases are NEVER stored here; they live
/// exclusively behind [KeyMaterialStore] / [SecretStore] (ADR-0009).
class SshKeyMetadata {
  const SshKeyMetadata({
    required this.id,
    required this.name,
    required this.fingerprint,
    required this.keyType,
    required this.hasPassphrase,
    required this.passphraseSaved,
    required this.storageMode,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String fingerprint;
  final SshKeyType keyType;
  final bool hasPassphrase;
  final bool passphraseSaved;
  final KeyStorageMode storageMode;
  final DateTime createdAt;
  final DateTime updatedAt;

  SshKeyMetadata copyWith({
    String? id,
    String? name,
    String? fingerprint,
    SshKeyType? keyType,
    bool? hasPassphrase,
    bool? passphraseSaved,
    KeyStorageMode? storageMode,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SshKeyMetadata(
      id: id ?? this.id,
      name: name ?? this.name,
      fingerprint: fingerprint ?? this.fingerprint,
      keyType: keyType ?? this.keyType,
      hasPassphrase: hasPassphrase ?? this.hasPassphrase,
      passphraseSaved: passphraseSaved ?? this.passphraseSaved,
      storageMode: storageMode ?? this.storageMode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'name': name,
      'fingerprint': fingerprint,
      'keyType': keyType.value,
      'hasPassphrase': hasPassphrase,
      'passphraseSaved': passphraseSaved,
      'storageMode': storageMode.value,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory SshKeyMetadata.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final name = json['name'];
    final fingerprint = json['fingerprint'];
    final keyType = json['keyType'];
    final hasPassphrase = json['hasPassphrase'];
    final passphraseSaved = json['passphraseSaved'];
    final storageMode = json['storageMode'];
    final createdAt = json['createdAt'];
    final updatedAt = json['updatedAt'];

    if (id is! String ||
        name is! String ||
        fingerprint is! String ||
        keyType is! String ||
        hasPassphrase is! bool ||
        passphraseSaved is! bool ||
        storageMode is! String ||
        createdAt is! String ||
        updatedAt is! String) {
      throw const FormatException('Invalid SshKeyMetadata JSON field types');
    }

    return SshKeyMetadata(
      id: id,
      name: name,
      fingerprint: fingerprint,
      keyType: SshKeyType.fromValue(keyType),
      hasPassphrase: hasPassphrase,
      passphraseSaved: passphraseSaved,
      storageMode: KeyStorageMode.fromValue(storageMode),
      createdAt: DateTime.parse(createdAt).toUtc(),
      updatedAt: DateTime.parse(updatedAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SshKeyMetadata &&
            other.id == id &&
            other.name == name &&
            other.fingerprint == fingerprint &&
            other.keyType == keyType &&
            other.hasPassphrase == hasPassphrase &&
            other.passphraseSaved == passphraseSaved &&
            other.storageMode == storageMode &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    fingerprint,
    keyType,
    hasPassphrase,
    passphraseSaved,
    storageMode,
    createdAt,
    updatedAt,
  );
}
