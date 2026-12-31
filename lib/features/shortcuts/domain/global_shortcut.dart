/// Immutable Global command Shortcut reusable across all Projects (schema v5).
class GlobalShortcut {
  const GlobalShortcut({
    required this.id,
    required this.groupId,
    required this.name,
    required this.command,
    this.isFavorite = false,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String groupId;
  final String name;
  final String command;
  final bool isFavorite;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  GlobalShortcut copyWith({
    String? id,
    String? groupId,
    String? name,
    String? command,
    bool? isFavorite,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GlobalShortcut(
      id: id ?? this.id,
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
        (other is GlobalShortcut &&
            other.id == id &&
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
    groupId,
    name,
    command,
    isFavorite,
    sortOrder,
    createdAt,
    updatedAt,
  );
}

/// Immutable Global Shortcut Group holding ordered [GlobalShortcut] items.
class GlobalShortcutGroup {
  const GlobalShortcutGroup({
    required this.id,
    required this.name,
    required this.sortOrder,
    this.shortcuts = const <GlobalShortcut>[],
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final int sortOrder;
  final List<GlobalShortcut> shortcuts;
  final DateTime createdAt;
  final DateTime updatedAt;

  GlobalShortcutGroup copyWith({
    String? id,
    String? name,
    int? sortOrder,
    List<GlobalShortcut>? shortcuts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GlobalShortcutGroup(
      id: id ?? this.id,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      shortcuts: shortcuts ?? this.shortcuts,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
