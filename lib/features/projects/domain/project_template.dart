import 'project_shortcut.dart';
import 'project_type.dart';

/// Single command shortcut inside a secret-free [ProjectTemplate].
class TemplateShortcutItem {
  const TemplateShortcutItem({
    required this.id,
    required this.name,
    required this.command,
    required this.sortOrder,
  });

  final String id;
  final String name;
  final String command;
  final int sortOrder;
}

/// Shortcut group inside a secret-free [ProjectTemplate].
class TemplateShortcutGroup {
  const TemplateShortcutGroup({
    required this.id,
    required this.name,
    required this.sortOrder,
    this.items = const <TemplateShortcutItem>[],
  });

  final String id;
  final String name;
  final int sortOrder;
  final List<TemplateShortcutItem> items;
}

/// Secret-free Project Template (built-in or user-defined custom).
class ProjectTemplate {
  const ProjectTemplate({
    required this.id,
    required this.name,
    required this.projectType,
    this.description = '',
    required this.isBuiltIn,
    this.groups = const <TemplateShortcutGroup>[],
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String name;
  final ProjectType projectType;
  final String description;
  final bool isBuiltIn;
  final List<TemplateShortcutGroup> groups;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Converts template groups into editable form drafts (fresh IDs on save).
  List<ShortcutGroupDraft> toDraftGroups() {
    return groups
        .map(
          (group) => ShortcutGroupDraft(
            name: group.name,
            items: group.items
                .map(
                  (item) =>
                      ShortcutItemDraft(name: item.name, command: item.command),
                )
                .toList(),
          ),
        )
        .toList();
  }
}

/// Built-in read-only templates shipped with SSH Manager (§3.4).
final class BuiltInProjectTemplates {
  const BuiltInProjectTemplates._();

  static const String laravelId = 'builtin-laravel';
  static const String nodeId = 'builtin-node';
  static const String flutterId = 'builtin-flutter';
  static const String customId = 'builtin-custom';

  static const ProjectTemplate laravel = ProjectTemplate(
    id: laravelId,
    name: 'Laravel',
    projectType: ProjectType.laravel,
    description:
        'Suggested Artisan, Composer, and Git shortcuts for PHP/Laravel apps.',
    isBuiltIn: true,
    groups: <TemplateShortcutGroup>[
      TemplateShortcutGroup(
        id: 'builtin-laravel-artisan',
        name: 'Artisan',
        sortOrder: 0,
        items: <TemplateShortcutItem>[
          TemplateShortcutItem(
            id: 'builtin-laravel-migrate',
            name: 'Migrate Status',
            command: 'php artisan migrate:status',
            sortOrder: 0,
          ),
          TemplateShortcutItem(
            id: 'builtin-laravel-optimize',
            name: 'Clear Cache',
            command: 'php artisan optimize:clear',
            sortOrder: 1,
          ),
          TemplateShortcutItem(
            id: 'builtin-laravel-tinker',
            name: 'Tinker',
            command: 'php artisan tinker',
            sortOrder: 2,
          ),
        ],
      ),
      TemplateShortcutGroup(
        id: 'builtin-laravel-git',
        name: 'Git',
        sortOrder: 1,
        items: <TemplateShortcutItem>[
          TemplateShortcutItem(
            id: 'builtin-laravel-status',
            name: 'Git Status',
            command: 'git status',
            sortOrder: 0,
          ),
          TemplateShortcutItem(
            id: 'builtin-laravel-pull',
            name: 'Git Pull',
            command: 'git pull',
            sortOrder: 1,
          ),
        ],
      ),
    ],
  );

  static const ProjectTemplate node = ProjectTemplate(
    id: nodeId,
    name: 'Node.js',
    projectType: ProjectType.node,
    description:
        'Suggested npm and service inspection shortcuts for Node.js apps.',
    isBuiltIn: true,
    groups: <TemplateShortcutGroup>[
      TemplateShortcutGroup(
        id: 'builtin-node-npm',
        name: 'npm',
        sortOrder: 0,
        items: <TemplateShortcutItem>[
          TemplateShortcutItem(
            id: 'builtin-node-install',
            name: 'Install Dependencies',
            command: 'npm install',
            sortOrder: 0,
          ),
          TemplateShortcutItem(
            id: 'builtin-node-build',
            name: 'Build',
            command: 'npm run build',
            sortOrder: 1,
          ),
          TemplateShortcutItem(
            id: 'builtin-node-test',
            name: 'Run Tests',
            command: 'npm test',
            sortOrder: 2,
          ),
        ],
      ),
      TemplateShortcutGroup(
        id: 'builtin-node-git',
        name: 'Git',
        sortOrder: 1,
        items: <TemplateShortcutItem>[
          TemplateShortcutItem(
            id: 'builtin-node-status',
            name: 'Git Status',
            command: 'git status',
            sortOrder: 0,
          ),
        ],
      ),
    ],
  );

  static const ProjectTemplate flutter = ProjectTemplate(
    id: flutterId,
    name: 'Flutter',
    projectType: ProjectType.flutter,
    description: 'Suggested Flutter & Dart maintenance shortcuts.',
    isBuiltIn: true,
    groups: <TemplateShortcutGroup>[
      TemplateShortcutGroup(
        id: 'builtin-flutter-cli',
        name: 'Flutter',
        sortOrder: 0,
        items: <TemplateShortcutItem>[
          TemplateShortcutItem(
            id: 'builtin-flutter-pub',
            name: 'Pub Get',
            command: 'flutter pub get',
            sortOrder: 0,
          ),
          TemplateShortcutItem(
            id: 'builtin-flutter-analyze',
            name: 'Analyze',
            command: 'flutter analyze',
            sortOrder: 1,
          ),
          TemplateShortcutItem(
            id: 'builtin-flutter-test',
            name: 'Test',
            command: 'flutter test',
            sortOrder: 2,
          ),
        ],
      ),
    ],
  );

  static const ProjectTemplate custom = ProjectTemplate(
    id: customId,
    name: 'Custom',
    projectType: ProjectType.custom,
    description:
        'Start with a blank project and define your own shortcut groups.',
    isBuiltIn: true,
  );

  static const List<ProjectTemplate> all = <ProjectTemplate>[
    laravel,
    node,
    flutter,
    custom,
  ];

  static ProjectTemplate? findById(String id) {
    for (final template in all) {
      if (template.id == id) {
        return template;
      }
    }
    return null;
  }

  static bool isBuiltInId(String id) => findById(id) != null;
}
