import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'secret_store.dart';

/// Persistence mode for imported SSH private key material.
///
/// Persisted exclusively by explicit stable string [value] — never `.index`.
enum KeyStorageMode {
  secureStore('secure_store'),
  wrappedFile('wrapped_file');

  const KeyStorageMode(this.value);

  final String value;

  static KeyStorageMode fromValue(String value) {
    return KeyStorageMode.values.firstWhere(
      (mode) => mode.value == value,
      orElse: () => throw FormatException('Unknown KeyStorageMode: $value'),
    );
  }
}

/// Provides the app-private directory for encrypted oversized key blobs.
abstract interface class AppPrivateDirectoryProvider {
  Future<Directory> getKeysDirectory();
}

/// Production [AppPrivateDirectoryProvider] backed by `path_provider`.
class PathProviderKeysDirectory implements AppPrivateDirectoryProvider {
  const PathProviderKeysDirectory();

  @override
  Future<Directory> getKeysDirectory() async {
    final supportDir = await getApplicationSupportDirectory();
    final keysDir = Directory(p.join(supportDir.path, 'encrypted_keys'));
    if (!keysDir.existsSync()) {
      await keysDir.create(recursive: true);
    }
    return keysDir;
  }
}

/// Owns secure storage, replacement, and deletion of SSH private key material
/// and optional saved passphrases (ADR-0009).
///
/// - Keys `<= 8192` bytes are stored base64-encoded directly in [SecretStore].
/// - Keys `> 8192` bytes are encrypted with a random 256-bit AES-GCM DEK kept
///   in [SecretStore]; only authenticated ciphertext JSON is written to an
///   app-private `.enc` file.
/// - Importing never mutates the caller's original source file.
class KeyMaterialStore {
  KeyMaterialStore({
    required this._secretStore,
    required this._directoryProvider,
    this.inlineThresholdBytes = defaultInlineThresholdBytes,
    Random? random,
  }) : _random = random ?? Random.secure();

  static const int defaultInlineThresholdBytes = 8192;

  final SecretStore _secretStore;
  final AppPrivateDirectoryProvider _directoryProvider;
  final int inlineThresholdBytes;
  final Random _random;
  final AesGcm _aesGcm = AesGcm.with256bits();

  String _materialKey(String keyId) => 'ssh_key_material_$keyId';
  String _dekKey(String keyId) => 'ssh_key_dek_$keyId';
  String _passphraseKey(String keyId) => 'ssh_key_passphrase_$keyId';

  Future<KeyStorageMode> saveKeyBytes({
    required String keyId,
    required List<int> keyBytes,
  }) async {
    _validateKeyId(keyId);
    // Clean up any previous storage representation before writing replacement.
    await _deleteMaterialOnly(keyId);

    if (keyBytes.length <= inlineThresholdBytes) {
      await _secretStore.write(_materialKey(keyId), base64Encode(keyBytes));
      return KeyStorageMode.secureStore;
    }

    final dek = List<int>.generate(32, (_) => _random.nextInt(256));
    final nonce = _aesGcm.newNonce();
    final secretBox = await _aesGcm.encrypt(
      keyBytes,
      secretKey: SecretKey(dek),
      nonce: nonce,
    );

    final file = await _encryptedFileFor(keyId);
    final payload = jsonEncode(<String, Object?>{
      'version': 1,
      'cipher': 'aes-256-gcm',
      'nonce': base64Encode(secretBox.nonce),
      'ciphertext': base64Encode(secretBox.cipherText),
      'mac': base64Encode(secretBox.mac.bytes),
    });

    await _secretStore.write(_dekKey(keyId), base64Encode(dek));
    await file.writeAsString(payload, flush: true);
    return KeyStorageMode.wrappedFile;
  }

  Future<List<int>?> readKeyBytes({
    required String keyId,
    required KeyStorageMode mode,
  }) async {
    _validateKeyId(keyId);
    return switch (mode) {
      KeyStorageMode.secureStore => await _readInline(keyId),
      KeyStorageMode.wrappedFile => await _readWrappedFile(keyId),
    };
  }

  Future<void> savePassphrase({
    required String keyId,
    required String passphrase,
  }) {
    _validateKeyId(keyId);
    return _secretStore.write(_passphraseKey(keyId), passphrase);
  }

  Future<String?> readPassphrase(String keyId) {
    _validateKeyId(keyId);
    return _secretStore.read(_passphraseKey(keyId));
  }

  Future<void> deletePassphrase(String keyId) {
    _validateKeyId(keyId);
    return _secretStore.delete(_passphraseKey(keyId));
  }

  Future<void> deleteKeyMaterial(String keyId) async {
    _validateKeyId(keyId);
    await _deleteMaterialOnly(keyId);
    await _secretStore.delete(_passphraseKey(keyId));
  }

  Future<List<int>?> _readInline(String keyId) async {
    final encoded = await _secretStore.read(_materialKey(keyId));
    if (encoded == null) {
      return null;
    }
    return base64Decode(encoded);
  }

  Future<List<int>?> _readWrappedFile(String keyId) async {
    final encodedDek = await _secretStore.read(_dekKey(keyId));
    final file = await _encryptedFileFor(keyId);
    if (encodedDek == null || !file.existsSync()) {
      return null;
    }
    final decoded =
        jsonDecode(await file.readAsString()) as Map<String, Object?>;
    final nonce = base64Decode(decoded['nonce'] as String);
    final ciphertext = base64Decode(decoded['ciphertext'] as String);
    final macBytes = base64Decode(decoded['mac'] as String);

    final secretBox = SecretBox(ciphertext, nonce: nonce, mac: Mac(macBytes));
    return _aesGcm.decrypt(
      secretBox,
      secretKey: SecretKey(base64Decode(encodedDek)),
    );
  }

  Future<void> _deleteMaterialOnly(String keyId) async {
    await _secretStore.delete(_materialKey(keyId));
    await _secretStore.delete(_dekKey(keyId));
    final file = await _encryptedFileFor(keyId);
    if (file.existsSync()) {
      final length = await file.length();
      if (length > 0) {
        await file.writeAsBytes(List<int>.filled(length, 0), flush: true);
      }
      await file.delete();
    }
  }

  Future<File> _encryptedFileFor(String keyId) async {
    final dir = await _directoryProvider.getKeysDirectory();
    return File(p.join(dir.path, '$keyId.enc'));
  }

  void _validateKeyId(String keyId) {
    final valid = RegExp(r'^[a-zA-Z0-9_-]{1,64}$').hasMatch(keyId);
    if (!valid) {
      throw const FormatException('Invalid SSH key identifier');
    }
  }
}
