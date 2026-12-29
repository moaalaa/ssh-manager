/// Source choice for the initial working directory of a new Terminal Tab.
///
/// Serialized exclusively by explicit stable string [value] — never `.index`.
enum NewTabPathSource {
  lastUsedPath('last_used_path'),
  projectPath('project_path');

  const NewTabPathSource(this.value);

  final String value;

  static NewTabPathSource fromValue(String value) {
    return NewTabPathSource.values.firstWhere(
      (source) => source.value == value,
      orElse: () => throw FormatException('Unknown NewTabPathSource: $value'),
    );
  }
}

/// Persisted metadata for an independent Terminal Tab inside a Project.
///
/// Terminal output and live remote shell process state are NEVER stored here.
class TerminalTab {
  const TerminalTab({
    required this.id,
    required this.projectId,
    required this.name,
    required this.sortOrder,
    required this.currentPath,
    this.fontSize,
    this.maxScrollbackLines,
    this.isActive = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String projectId;
  final String name;
  final int sortOrder;
  final String currentPath;
  final double? fontSize;
  final int? maxScrollbackLines;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  TerminalTab copyWith({
    String? id,
    String? projectId,
    String? name,
    int? sortOrder,
    String? currentPath,
    double? fontSize,
    bool clearFontSize = false,
    int? maxScrollbackLines,
    bool clearMaxScrollbackLines = false,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TerminalTab(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      currentPath: currentPath ?? this.currentPath,
      fontSize: clearFontSize ? null : (fontSize ?? this.fontSize),
      maxScrollbackLines: clearMaxScrollbackLines
          ? null
          : (maxScrollbackLines ?? this.maxScrollbackLines),
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'projectId': projectId,
      'name': name,
      'sortOrder': sortOrder,
      'currentPath': currentPath,
      'fontSize': fontSize,
      'maxScrollbackLines': maxScrollbackLines,
      'isActive': isActive,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory TerminalTab.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final projectId = json['projectId'];
    final name = json['name'];
    final sortOrder = json['sortOrder'];
    final currentPath = json['currentPath'];
    final fontSize = json['fontSize'];
    final maxScrollbackLines = json['maxScrollbackLines'];
    final isActive = json['isActive'];
    final createdAt = json['createdAt'];
    final updatedAt = json['updatedAt'];

    if (id is! String ||
        projectId is! String ||
        name is! String ||
        sortOrder is! int ||
        currentPath is! String ||
        (fontSize != null && fontSize is! num) ||
        (maxScrollbackLines != null && maxScrollbackLines is! int) ||
        isActive is! bool ||
        createdAt is! String ||
        updatedAt is! String) {
      throw const FormatException('Invalid TerminalTab JSON field types');
    }

    return TerminalTab(
      id: id,
      projectId: projectId,
      name: name,
      sortOrder: sortOrder,
      currentPath: currentPath,
      fontSize: (fontSize as num?)?.toDouble(),
      maxScrollbackLines: maxScrollbackLines as int?,
      isActive: isActive,
      createdAt: DateTime.parse(createdAt).toUtc(),
      updatedAt: DateTime.parse(updatedAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TerminalTab &&
            other.id == id &&
            other.projectId == projectId &&
            other.name == name &&
            other.sortOrder == sortOrder &&
            other.currentPath == currentPath &&
            other.fontSize == fontSize &&
            other.maxScrollbackLines == maxScrollbackLines &&
            other.isActive == isActive &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    name,
    sortOrder,
    currentPath,
    fontSize,
    maxScrollbackLines,
    isActive,
    createdAt,
    updatedAt,
  );
}
