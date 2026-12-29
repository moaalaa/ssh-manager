import 'connection_behavior.dart';
import 'project_type.dart';

/// Immutable non-secret Project configuration owned by a single Server.
///
/// The same logical project may exist independently on multiple Servers; no
/// tenant or environment abstraction is introduced.
class Project {
  const Project({
    required this.id,
    required this.serverId,
    required this.name,
    required this.remotePath,
    required this.projectType,
    this.sshKeyId,
    this.connectionBehavior = ConnectionBehavior.manual,
    this.notifyOnCommandComplete = true,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String serverId;
  final String name;
  final String remotePath;
  final ProjectType projectType;
  final String? sshKeyId;
  final ConnectionBehavior connectionBehavior;
  final bool notifyOnCommandComplete;
  final DateTime createdAt;
  final DateTime updatedAt;

  Project copyWith({
    String? id,
    String? serverId,
    String? name,
    String? remotePath,
    ProjectType? projectType,
    String? sshKeyId,
    bool clearSshKey = false,
    ConnectionBehavior? connectionBehavior,
    bool? notifyOnCommandComplete,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Project(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      name: name ?? this.name,
      remotePath: remotePath ?? this.remotePath,
      projectType: projectType ?? this.projectType,
      sshKeyId: clearSshKey ? null : (sshKeyId ?? this.sshKeyId),
      connectionBehavior: connectionBehavior ?? this.connectionBehavior,
      notifyOnCommandComplete:
          notifyOnCommandComplete ?? this.notifyOnCommandComplete,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'serverId': serverId,
      'name': name,
      'remotePath': remotePath,
      'projectType': projectType.value,
      'sshKeyId': sshKeyId,
      'connectionBehavior': connectionBehavior.value,
      'notifyOnCommandComplete': notifyOnCommandComplete,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory Project.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final serverId = json['serverId'];
    final name = json['name'];
    final remotePath = json['remotePath'];
    final projectType = json['projectType'];
    final sshKeyId = json['sshKeyId'];
    final connectionBehavior = json['connectionBehavior'];
    final notifyOnCommandComplete = json['notifyOnCommandComplete'];
    final createdAt = json['createdAt'];
    final updatedAt = json['updatedAt'];

    if (id is! String ||
        serverId is! String ||
        name is! String ||
        remotePath is! String ||
        projectType is! String ||
        (sshKeyId != null && sshKeyId is! String) ||
        connectionBehavior is! String ||
        notifyOnCommandComplete is! bool ||
        createdAt is! String ||
        updatedAt is! String) {
      throw const FormatException('Invalid Project JSON field types');
    }

    return Project(
      id: id,
      serverId: serverId,
      name: name,
      remotePath: remotePath,
      projectType: ProjectType.fromValue(projectType),
      sshKeyId: sshKeyId as String?,
      connectionBehavior: ConnectionBehavior.fromValue(connectionBehavior),
      notifyOnCommandComplete: notifyOnCommandComplete,
      createdAt: DateTime.parse(createdAt).toUtc(),
      updatedAt: DateTime.parse(updatedAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Project &&
            other.id == id &&
            other.serverId == serverId &&
            other.name == name &&
            other.remotePath == remotePath &&
            other.projectType == projectType &&
            other.sshKeyId == sshKeyId &&
            other.connectionBehavior == connectionBehavior &&
            other.notifyOnCommandComplete == notifyOnCommandComplete &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    name,
    remotePath,
    projectType,
    sshKeyId,
    connectionBehavior,
    notifyOnCommandComplete,
    createdAt,
    updatedAt,
  );
}
