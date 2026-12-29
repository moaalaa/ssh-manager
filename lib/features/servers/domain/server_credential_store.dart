import '../../../core/security/secret_store.dart';

/// Stores server SSH passwords strictly in platform Keystore-backed
/// [SecretStore] (ADR-0009), never in SQLite or JSON.
class ServerCredentialStore {
  const ServerCredentialStore(this._secretStore);

  final SecretStore _secretStore;

  String _passwordKey(String serverId) => 'server_password_$serverId';

  Future<void> savePassword(String serverId, String password) {
    return _secretStore.write(_passwordKey(serverId), password);
  }

  Future<String?> readPassword(String serverId) {
    return _secretStore.read(_passwordKey(serverId));
  }

  Future<bool> hasPassword(String serverId) async {
    final value = await _secretStore.read(_passwordKey(serverId));
    return value != null && value.isNotEmpty;
  }

  Future<void> deletePassword(String serverId) {
    return _secretStore.delete(_passwordKey(serverId));
  }
}
