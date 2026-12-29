/// Immutable Project-specific command Shortcut.
class ProjectShortcut {
  const ProjectShortcut({
    required this.id,
    required this.projectId,
    required this.groupId,
    required this.name,
    required this.command,
    this.isFavorite = false,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String projectId;
  final String groupId;
  final String name;
  final String command;
  final bool isFavorite;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProjectShortcut copyWith({
    String? id,
    String? projectId,
    String? groupId,
    String? name,
    String? command,
    bool? isFavorite,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectShortcut(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      groupId: groupId ?? this.groupId,
      name: name ?? this.name,
      command: command ?? this.command,
      isFavorite: isFavorite ?? this.isFavorite,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ProjectShortcut &&
            other.id == id &&
            other.projectId == projectId &&
            other.groupId == groupId &&
            other.name == name &&
            other.command == command &&
            other.isFavorite == isFavorite &&
            other.sortOrder == sortOrder &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    groupId,
    name,
    command,
    isFavorite,
    sortOrder,
    createdAt,
    updatedAt,
  );
}

/// Immutable Shortcut Group holding ordered [ProjectShortcut] items.
class ProjectShortcutGroup {
  const ProjectShortcutGroup({
    required this.id,
    required this.projectId,
    required this.name,
    required this.sortOrder,
    this.shortcuts = const <ProjectShortcut>[],
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String projectId;
  final String name;
  final int sortOrder;
  final List<ProjectShortcut> shortcuts;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProjectShortcutGroup copyWith({
    String? id,
    String? projectId,
    String? name,
    int? sortOrder,
    List<ProjectShortcut>? shortcuts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectShortcutGroup(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      shortcuts: shortcuts ?? this.shortcuts,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Editable draft for a single command shortcut used in Project/Template forms.
class ShortcutItemDraft {
  const ShortcutItemDraft({
    this.id,
    required this.name,
    required this.command,
    this.isFavorite = false,
  });

  final String? id;
  final String name;
  final String command;
  final bool isFavorite;

  ShortcutItemDraft copyWith({
    String? id,
    String? name,
    String? command,
    bool? isFavorite,
  }) {
    return ShortcutItemDraft(
      id: id ?? this.id,
      name: name ?? this.name,
      command: command ?? this.command,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

/// Editable draft for a shortcut group used in Project/Template forms.
class ShortcutGroupDraft {
  const ShortcutGroupDraft({
    this.id,
    required this.name,
    this.items = const <ShortcutItemDraft>[],
  });

  final String? id;
  final String name;
  final List<ShortcutItemDraft> items;

  ShortcutGroupDraft copyWith({
    String? id,
    String? name,
    List<ShortcutItemDraft>? items,
  }) {
    return ShortcutGroupDraft(
      id: id ?? this.id,
      name: name ?? this.name,
      items: items ?? this.items,
    );
  }
}
