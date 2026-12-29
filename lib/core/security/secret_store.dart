/// Typed failure raised by [SecretStore] without exposing secret values.
class SecretStoreException implements Exception {
  const SecretStoreException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'SecretStoreException: $message';
}

/// Pure-Dart boundary for platform Keystore-backed secret storage.
abstract interface class SecretStore {
  Future<String?> read(String key);

  Future<void> write(String key, String value);

  Future<void> delete(String key);

  Future<bool> containsKey(String key);

  Future<void> deleteAll();
}
