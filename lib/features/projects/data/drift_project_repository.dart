import 'package:drift/drift.dart';

import '../../../core/storage/app_database.dart';
import '../../servers/domain/server_contracts.dart';
import '../../ssh_keys/domain/ssh_key_usage.dart';
import '../domain/connection_behavior.dart';
import '../domain/project.dart';
import '../domain/project_note.dart';
import '../domain/project_repository.dart';
import '../domain/project_shortcut.dart';
import '../domain/project_template.dart';
import '../domain/project_type.dart';

/// Drift-backed implementation of [ProjectRepository],
/// [ServerProjectCountProvider], and the Projects side of [SshKeyUsageLookup].
class DriftProjectRepository
    implements
        ProjectRepository,
        ServerProjectCountProvider,
        SshKeyUsageLookup {
  DriftProjectRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<Project>> listProjectsForServer(String serverId) async {
    final rows =
        await (_database.select(_database.projects)
              ..where((tbl) => tbl.serverId.equals(serverId))
              ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
            .get();
    return rows.map(_mapProject).toList(growable: false);
  }

  @override
  Future<Project?> getProjectById(String projectId) async {
    final row = await (_database.select(
      _database.projects,
    )..where((tbl) => tbl.id.equals(projectId))).getSingleOrNull();
    return row == null ? null : _mapProject(row);
  }

  @override
  Future<void> saveProjectWithShortcuts({
    required Project project,
    required List<ProjectShortcutGroup> groups,
  }) async {
    await _database.transaction(() async {
      await _database
          .into(_database.projects)
          .insertOnConflictUpdate(
            ProjectsCompanion.insert(
              id: project.id,
              serverId: project.serverId,
              name: project.name,
              remotePath: project.remotePath,
              projectTypeValue: project.projectType.value,
              sshKeyId: Value<String?>(project.sshKeyId),
              connectionBehaviorValue: project.connectionBehavior.value,
              notifyOnCommandComplete: Value<bool>(
                project.notifyOnCommandComplete,
              ),
              createdAtEpochMs: project.createdAt
                  .toUtc()
                  .millisecondsSinceEpoch,
              updatedAtEpochMs: project.updatedAt
                  .toUtc()
                  .millisecondsSinceEpoch,
            ),
          );

      // Replacing groups cascades cleanly to project_shortcuts while leaving
      // project_notes untouched.
      await (_database.delete(
        _database.projectShortcutGroups,
      )..where((tbl) => tbl.projectId.equals(project.id))).go();

      for (final group in groups) {
        await _database
            .into(_database.projectShortcutGroups)
            .insert(
              ProjectShortcutGroupsCompanion.insert(
                id: group.id,
                projectId: project.id,
                name: group.name,
                sortOrder: group.sortOrder,
                createdAtEpochMs: group.createdAt
                    .toUtc()
                    .millisecondsSinceEpoch,
                updatedAtEpochMs: group.updatedAt
                    .toUtc()
                    .millisecondsSinceEpoch,
              ),
            );
        if (group.shortcuts.isNotEmpty) {
          await _database.batch((batch) {
            for (final item in group.shortcuts) {
              batch.insert(
                _database.projectShortcuts,
                ProjectShortcutsCompanion.insert(
                  id: item.id,
                  projectId: project.id,
                  groupId: group.id,
                  name: item.name,
                  command: item.command,
                  isFavorite: Value<bool>(item.isFavorite),
                  sortOrder: item.sortOrder,
                  createdAtEpochMs: item.createdAt
                      .toUtc()
                      .millisecondsSinceEpoch,
                  updatedAtEpochMs: item.updatedAt
                      .toUtc()
                      .millisecondsSinceEpoch,
                ),
              );
            }
          });
        }
      }
    });
  }

  @override
  Future<void> deleteProject(String projectId) async {
    await (_database.delete(
      _database.projects,
    )..where((tbl) => tbl.id.equals(projectId))).go();
  }

  @override
  Future<List<ProjectShortcutGroup>> listShortcutGroups(
    String projectId,
  ) async {
    final groupRows =
        await (_database.select(_database.projectShortcutGroups)
              ..where((tbl) => tbl.projectId.equals(projectId))
              ..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)]))
            .get();
    final shortcutRows =
        await (_database.select(_database.projectShortcuts)
              ..where((tbl) => tbl.projectId.equals(projectId))
              ..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)]))
            .get();

    final itemsByGroup = <String, List<ProjectShortcut>>{};
    for (final row in shortcutRows) {
      itemsByGroup
          .putIfAbsent(row.groupId, () => <ProjectShortcut>[])
          .add(_mapShortcut(row));
    }

    return groupRows
        .map(
          (row) => ProjectShortcutGroup(
            id: row.id,
            projectId: row.projectId,
            name: row.name,
            sortOrder: row.sortOrder,
            shortcuts: List<ProjectShortcut>.unmodifiable(
              itemsByGroup[row.id] ?? const <ProjectShortcut>[],
            ),
            createdAt: DateTime.fromMillisecondsSinceEpoch(
              row.createdAtEpochMs,
              isUtc: true,
            ),
            updatedAt: DateTime.fromMillisecondsSinceEpoch(
              row.updatedAtEpochMs,
              isUtc: true,
            ),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<ProjectNote?> getNote(String projectId) async {
    final row = await (_database.select(
      _database.projectNotes,
    )..where((tbl) => tbl.projectId.equals(projectId))).getSingleOrNull();
    if (row == null) {
      return null;
    }
    return ProjectNote(
      projectId: row.projectId,
      content: row.content,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        row.updatedAtEpochMs,
        isUtc: true,
      ),
    );
  }

  @override
  Future<void> saveNote(ProjectNote note) async {
    await _database
        .into(_database.projectNotes)
        .insertOnConflictUpdate(
          ProjectNotesCompanion.insert(
            projectId: note.projectId,
            content: Value<String>(note.content),
            updatedAtEpochMs: note.updatedAt.toUtc().millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<List<Project>> findProjectsUsingKey(String sshKeyId) async {
    final rows = await (_database.select(
      _database.projects,
    )..where((tbl) => tbl.sshKeyId.equals(sshKeyId))).get();
    return rows.map(_mapProject).toList(growable: false);
  }

  @override
  Future<List<SshKeyUsageReference>> findUsages(String keyId) async {
    final projects = await findProjectsUsingKey(keyId);
    return projects
        .map(
          (project) => SshKeyUsageReference(
            kind: SshKeyUsageKind.project,
            id: project.id,
            name: project.name,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<Map<String, int>> countProjectsByServer() async {
    final rows = await _database.select(_database.projects).get();
    final counts = <String, int>{};
    for (final row in rows) {
      counts[row.serverId] = (counts[row.serverId] ?? 0) + 1;
    }
    return counts;
  }

  @override
  Future<Map<String, int>> getProjectCountsByServer() {
    return countProjectsByServer();
  }

  @override
  Future<List<ProjectTemplate>> listCustomTemplates() async {
    final templateRows = await (_database.select(
      _database.projectTemplates,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.name)])).get();
    final groupRows = await (_database.select(
      _database.templateShortcutGroups,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)])).get();
    final itemRows = await (_database.select(
      _database.templateShortcuts,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)])).get();

    final itemsByGroup = <String, List<TemplateShortcutItem>>{};
    for (final row in itemRows) {
      itemsByGroup
          .putIfAbsent(row.groupId, () => <TemplateShortcutItem>[])
          .add(
            TemplateShortcutItem(
              id: row.id,
              name: row.name,
              command: row.command,
              sortOrder: row.sortOrder,
            ),
          );
    }

    final groupsByTemplate = <String, List<TemplateShortcutGroup>>{};
    for (final row in groupRows) {
      groupsByTemplate
          .putIfAbsent(row.templateId, () => <TemplateShortcutGroup>[])
          .add(
            TemplateShortcutGroup(
              id: row.id,
              name: row.name,
              sortOrder: row.sortOrder,
              items: List<TemplateShortcutItem>.unmodifiable(
                itemsByGroup[row.id] ?? const <TemplateShortcutItem>[],
              ),
            ),
          );
    }

    return templateRows
        .map(
          (row) => ProjectTemplate(
            id: row.id,
            name: row.name,
            projectType: ProjectType.fromValue(row.projectTypeValue),
            description: row.description,
            isBuiltIn: false,
            groups: List<TemplateShortcutGroup>.unmodifiable(
              groupsByTemplate[row.id] ?? const <TemplateShortcutGroup>[],
            ),
            createdAt: DateTime.fromMillisecondsSinceEpoch(
              row.createdAtEpochMs,
              isUtc: true,
            ),
            updatedAt: DateTime.fromMillisecondsSinceEpoch(
              row.updatedAtEpochMs,
              isUtc: true,
            ),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<ProjectTemplate?> getCustomTemplateById(String templateId) async {
    final all = await listCustomTemplates();
    for (final template in all) {
      if (template.id == templateId) {
        return template;
      }
    }
    return null;
  }

  @override
  Future<void> saveCustomTemplate(ProjectTemplate template) async {
    final nowMs = (template.updatedAt ?? DateTime.now().toUtc())
        .toUtc()
        .millisecondsSinceEpoch;
    final createdMs = (template.createdAt ?? DateTime.now().toUtc())
        .toUtc()
        .millisecondsSinceEpoch;

    await _database.transaction(() async {
      await _database
          .into(_database.projectTemplates)
          .insertOnConflictUpdate(
            ProjectTemplatesCompanion.insert(
              id: template.id,
              name: template.name,
              projectTypeValue: template.projectType.value,
              description: Value<String>(template.description),
              createdAtEpochMs: createdMs,
              updatedAtEpochMs: nowMs,
            ),
          );

      await (_database.delete(
        _database.templateShortcutGroups,
      )..where((tbl) => tbl.templateId.equals(template.id))).go();

      for (final group in template.groups) {
        await _database
            .into(_database.templateShortcutGroups)
            .insert(
              TemplateShortcutGroupsCompanion.insert(
                id: group.id,
                templateId: template.id,
                name: group.name,
                sortOrder: group.sortOrder,
              ),
            );
        if (group.items.isNotEmpty) {
          await _database.batch((batch) {
            for (final item in group.items) {
              batch.insert(
                _database.templateShortcuts,
                TemplateShortcutsCompanion.insert(
                  id: item.id,
                  templateId: template.id,
                  groupId: group.id,
                  name: item.name,
                  command: item.command,
                  sortOrder: item.sortOrder,
                ),
              );
            }
          });
        }
      }
    });
  }

  @override
  Future<void> deleteCustomTemplate(String templateId) async {
    await (_database.delete(
      _database.projectTemplates,
    )..where((tbl) => tbl.id.equals(templateId))).go();
  }

  Project _mapProject(ProjectRow row) {
    return Project(
      id: row.id,
      serverId: row.serverId,
      name: row.name,
      remotePath: row.remotePath,
      projectType: ProjectType.fromValue(row.projectTypeValue),
      sshKeyId: row.sshKeyId,
      connectionBehavior: ConnectionBehavior.fromValue(
        row.connectionBehaviorValue,
      ),
      notifyOnCommandComplete: row.notifyOnCommandComplete,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        row.createdAtEpochMs,
        isUtc: true,
      ),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        row.updatedAtEpochMs,
        isUtc: true,
      ),
    );
  }

  ProjectShortcut _mapShortcut(ProjectShortcutRow row) {
    return ProjectShortcut(
      id: row.id,
      projectId: row.projectId,
      groupId: row.groupId,
      name: row.name,
      command: row.command,
      isFavorite: row.isFavorite,
      sortOrder: row.sortOrder,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        row.createdAtEpochMs,
        isUtc: true,
      ),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        row.updatedAtEpochMs,
        isUtc: true,
      ),
    );
  }
}
