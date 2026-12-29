import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'secret_store.dart';

/// [SecretStore] backed by `flutter_secure_storage` v10+ on Android Keystore
/// using RSA-OAEP key wrapping and AES-GCM storage encryption (ADR-0009).
class SecureStorageSecretStore implements SecretStore {
  SecureStorageSecretStore({FlutterSecureStorage? storage})
    : _storage = storage ?? _defaultStorage;

  static const FlutterSecureStorage _defaultStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      keyCipherAlgorithm:
          KeyCipherAlgorithm.RSA_ECB_OAEPwithSHA_256andMGF1Padding,
      storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
      migrateOnAlgorithmChange: true,
    ),
  );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } on PlatformException catch (error) {
      throw SecretStoreException(
        'Failed to read secret for key "$key" (${error.code})',
        cause: error,
      );
    }
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on PlatformException catch (error) {
      throw SecretStoreException(
        'Failed to write secret for key "$key" (${error.code})',
        cause: error,
      );
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } on PlatformException catch (error) {
      throw SecretStoreException(
        'Failed to delete secret for key "$key" (${error.code})',
        cause: error,
      );
    }
  }

  @override
  Future<bool> containsKey(String key) async {
    try {
      return await _storage.containsKey(key: key);
    } on PlatformException catch (error) {
      throw SecretStoreException(
        'Failed to check secret existence for key "$key" (${error.code})',
        cause: error,
      );
    }
  }

  @override
  Future<void> deleteAll() async {
    try {
      await _storage.deleteAll();
    } on PlatformException catch (error) {
      throw SecretStoreException(
        'Failed to clear secure storage (${error.code})',
        cause: error,
      );
    }
  }
}
