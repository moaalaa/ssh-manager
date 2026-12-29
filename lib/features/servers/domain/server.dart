import '../../ssh/domain/auth_method.dart';

/// Immutable, non-secret SSH Server configuration model.
///
/// Server passwords are NEVER stored on this model or in SQLite; they are
/// managed exclusively through `ServerCredentialStore` (`SecretStore`).
class Server {
  const Server({
    required this.id,
    required this.name,
    required this.host,
    required this.port,
    required this.username,
    required this.authMethod,
    this.sshKeyId,
    this.groupId,
    this.tagIds = const <String>[],
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String host;
  final int port;
  final String username;
  final AuthMethod authMethod;
  final String? sshKeyId;
  final String? groupId;
  final List<String> tagIds;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get endpointLabel => '$username@$host:$port';

  Server copyWith({
    String? id,
    String? name,
    String? host,
    int? port,
    String? username,
    AuthMethod? authMethod,
    String? sshKeyId,
    bool clearSshKey = false,
    String? groupId,
    bool clearGroup = false,
    List<String>? tagIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Server(
      id: id ?? this.id,
      name: name ?? this.name,
      host: host ?? this.host,
      port: port ?? this.port,
      username: username ?? this.username,
      authMethod: authMethod ?? this.authMethod,
      sshKeyId: clearSshKey ? null : (sshKeyId ?? this.sshKeyId),
      groupId: clearGroup ? null : (groupId ?? this.groupId),
      tagIds: tagIds ?? this.tagIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'name': name,
      'host': host,
      'port': port,
      'username': username,
      'authMethod': authMethod.value,
      'sshKeyId': sshKeyId,
      'groupId': groupId,
      'tagIds': tagIds,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory Server.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final name = json['name'];
    final host = json['host'];
    final port = json['port'];
    final username = json['username'];
    final authMethod = json['authMethod'];
    final sshKeyId = json['sshKeyId'];
    final groupId = json['groupId'];
    final rawTagIds = json['tagIds'];
    final createdAt = json['createdAt'];
    final updatedAt = json['updatedAt'];

    if (id is! String ||
        name is! String ||
        host is! String ||
        port is! int ||
        username is! String ||
        authMethod is! String ||
        (sshKeyId != null && sshKeyId is! String) ||
        (groupId != null && groupId is! String) ||
        rawTagIds is! List<Object?> ||
        createdAt is! String ||
        updatedAt is! String) {
      throw const FormatException('Invalid Server JSON field types');
    }

    final tagIds = <String>[];
    for (final item in rawTagIds) {
      if (item is! String) {
        throw const FormatException('Invalid Server.tagIds entry');
      }
      tagIds.add(item);
    }

    return Server(
      id: id,
      name: name,
      host: host,
      port: port,
      username: username,
      authMethod: AuthMethod.fromValue(authMethod),
      sshKeyId: sshKeyId as String?,
      groupId: groupId as String?,
      tagIds: List<String>.unmodifiable(tagIds),
      createdAt: DateTime.parse(createdAt).toUtc(),
      updatedAt: DateTime.parse(updatedAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Server &&
            other.id == id &&
            other.name == name &&
            other.host == host &&
            other.port == port &&
            other.username == username &&
            other.authMethod == authMethod &&
            other.sshKeyId == sshKeyId &&
            other.groupId == groupId &&
            _listEquals(other.tagIds, tagIds) &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    host,
    port,
    username,
    authMethod,
    sshKeyId,
    groupId,
    Object.hashAll(tagIds),
    createdAt,
    updatedAt,
  );
}

bool _listEquals(List<String> a, List<String> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
