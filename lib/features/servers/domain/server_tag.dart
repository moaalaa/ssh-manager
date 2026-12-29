/// Immutable flexible tag used to classify and filter Servers.
class ServerTag {
  const ServerTag({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  final String id;
  final String name;
  final DateTime createdAt;

  ServerTag copyWith({String? id, String? name, DateTime? createdAt}) {
    return ServerTag(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'name': name,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  factory ServerTag.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final name = json['name'];
    final createdAt = json['createdAt'];
    if (id is! String || name is! String || createdAt is! String) {
      throw const FormatException('Invalid ServerTag JSON field types');
    }
    return ServerTag(
      id: id,
      name: name,
      createdAt: DateTime.parse(createdAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerTag &&
            other.id == id &&
            other.name == name &&
            other.createdAt == createdAt);
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt);
}
