/// Separately persisted plain-text Project Notes.
///
/// Always kept separate from Terminal Output and Command History.
class ProjectNote {
  const ProjectNote({
    required this.projectId,
    required this.content,
    required this.updatedAt,
  });

  final String projectId;
  final String content;
  final DateTime updatedAt;

  ProjectNote copyWith({
    String? projectId,
    String? content,
    DateTime? updatedAt,
  }) {
    return ProjectNote(
      projectId: projectId ?? this.projectId,
      content: content ?? this.content,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'projectId': projectId,
      'content': content,
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory ProjectNote.fromJson(Map<String, Object?> json) {
    final projectId = json['projectId'];
    final content = json['content'];
    final updatedAt = json['updatedAt'];
    if (projectId is! String || content is! String || updatedAt is! String) {
      throw const FormatException('Invalid ProjectNote JSON field types');
    }
    return ProjectNote(
      projectId: projectId,
      content: content,
      updatedAt: DateTime.parse(updatedAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ProjectNote &&
            other.projectId == projectId &&
            other.content == content &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode => Object.hash(projectId, content, updatedAt);
}
