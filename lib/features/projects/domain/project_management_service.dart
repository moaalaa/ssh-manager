import '../../../core/id/id_generator.dart';
import '../../../core/storage/ssh_key_metadata_repository.dart';
import '../../../core/time/clock.dart';
import 'project.dart';
import 'project_note.dart';
import 'project_repository.dart';
import 'project_shortcut.dart';
import 'project_template.dart';
import 'project_validator.dart';

class ProjectValidationException implements Exception {
  const ProjectValidationException(this.errors);

  final Set<ProjectValidationErrorCode> errors;

  @override
  String toString() =>
      'ProjectValidationException(${errors.map((e) => e.value).join(', ')})';
}

/// Complete read bundle for the Project Details screen.
class ProjectDetails {
  const ProjectDetails({
    required this.project,
    required this.noteContent,
    required this.shortcutGroups,
    this.sshKeyName,
  });

  final Project project;
  final String noteContent;
  final List<ProjectShortcutGroup> shortcutGroups;
  final String? sshKeyName;
}

/// Coordinates Project CRUD, duplication, plain-text notes, shortcuts, and
/// built-in/custom secret-free templates (`Product Requirements §3.3–3.6`).
class ProjectManagementService {
  const ProjectManagementService({
    required this._projectRepository,
    required this._keyMetadataRepository,
    required this._idGenerator,
    required this._clock,
    this.validator = const ProjectValidator(),
  });

  final ProjectRepository _projectRepository;
  final SshKeyMetadataRepository _keyMetadataRepository;
  final IdGenerator _idGenerator;
  final Clock _clock;
  final ProjectValidator validator;

  Future<List<Project>> listProjectsForServer(String serverId) {
    return _projectRepository.listProjectsForServer(serverId);
  }

  List<Project> filterProjects(List<Project> projects, String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return projects;
    }
    return projects
        .where(
          (project) =>
              project.name.toLowerCase().contains(normalized) ||
              project.remotePath.toLowerCase().contains(normalized) ||
              project.projectType.value.toLowerCase().contains(normalized),
        )
        .toList(growable: false);
  }

  Future<ProjectDetails?> getProjectDetails(String projectId) async {
    final project = await _projectRepository.getProjectById(projectId);
    if (project == null) {
      return null;
    }
    final note = await _projectRepository.getNote(projectId);
    final groups = await _projectRepository.listShortcutGroups(projectId);
    String? keyName;
    if (project.sshKeyId != null) {
      keyName = (await _keyMetadataRepository.getById(project.sshKeyId!))?.name;
    }
    return ProjectDetails(
      project: project,
      noteContent: note?.content ?? '',
      shortcutGroups: groups,
      sshKeyName: keyName,
    );
  }

  Future<Project> saveProject(ProjectDraft draft) async {
    final validation = validator.validateProject(draft);
    if (!validation.isValid) {
      throw ProjectValidationException(validation.errors);
    }

    final existing = draft.existingProjectId == null
        ? null
        : await _projectRepository.getProjectById(draft.existingProjectId!);
    final now = _clock.now().toUtc();
    final projectId = existing?.id ?? _idGenerator.nextId();
    final trimmedKeyId =
        (draft.sshKeyId == null || draft.sshKeyId!.trim().isEmpty)
        ? null
        : draft.sshKeyId!.trim();

    final project = Project(
      id: projectId,
      serverId: draft.serverId.trim(),
      name: draft.name.trim(),
      remotePath: draft.remotePath.trim(),
      projectType: draft.projectType,
      sshKeyId: trimmedKeyId,
      connectionBehavior: draft.connectionBehavior,
      notifyOnCommandComplete: draft.notifyOnCommandComplete,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final groups = <ProjectShortcutGroup>[];
    for (var gIndex = 0; gIndex < draft.shortcutGroups.length; gIndex++) {
      final groupDraft = draft.shortcutGroups[gIndex];
      final groupId = (groupDraft.id != null && groupDraft.id!.isNotEmpty)
          ? groupDraft.id!
          : _idGenerator.nextId();
      final items = <ProjectShortcut>[];
      for (var iIndex = 0; iIndex < groupDraft.items.length; iIndex++) {
        final itemDraft = groupDraft.items[iIndex];
        final itemId = (itemDraft.id != null && itemDraft.id!.isNotEmpty)
            ? itemDraft.id!
            : _idGenerator.nextId();
        items.add(
          ProjectShortcut(
            id: itemId,
            projectId: projectId,
            groupId: groupId,
            name: itemDraft.name.trim(),
            command: itemDraft.command.trim(),
            isFavorite: itemDraft.isFavorite,
            sortOrder: iIndex,
            createdAt: now,
            updatedAt: now,
          ),
        );
      }
      groups.add(
        ProjectShortcutGroup(
          id: groupId,
          projectId: projectId,
          name: groupDraft.name.trim(),
          sortOrder: gIndex,
          shortcuts: List<ProjectShortcut>.unmodifiable(items),
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    await _projectRepository.saveProjectWithShortcuts(
      project: project,
      groups: groups,
    );
    return project;
  }

  /// Deletes the project (plus cascading notes/shortcuts). Never deletes the
  /// owning Server.
  Future<void> deleteProject(String projectId) {
    return _projectRepository.deleteProject(projectId);
  }

  Future<ProjectNote> saveNote({
    required String projectId,
    required String content,
  }) async {
    final note = ProjectNote(
      projectId: projectId,
      content: content,
      updatedAt: _clock.now().toUtc(),
    );
    await _projectRepository.saveNote(note);
    return note;
  }

  /// Duplicates a Project's configuration and Shortcut Groups/Items onto
  /// [destinationServerId] with fresh IDs.
  ///
  /// - Retains `sshKeyId` ONLY if that key still exists in the Key Library.
  /// - Excludes Terminal Sessions and Command History (§3.5).
  Future<Project> duplicateProject({
    required String sourceProjectId,
    required String destinationServerId,
    required String newName,
    required String newRemotePath,
  }) async {
    final source = await _projectRepository.getProjectById(sourceProjectId);
    if (source == null) {
      throw const FormatException('Source project not found.');
    }
    final sourceGroups = await _projectRepository.listShortcutGroups(
      sourceProjectId,
    );

    String? retainedKeyId;
    if (source.sshKeyId != null) {
      final exists = await _keyMetadataRepository.getById(source.sshKeyId!);
      retainedKeyId = exists?.id;
    }

    final draftGroups = sourceGroups
        .map(
          (group) => ShortcutGroupDraft(
            name: group.name,
            items: group.shortcuts
                .map(
                  (item) => ShortcutItemDraft(
                    name: item.name,
                    command: item.command,
                    isFavorite: item.isFavorite,
                  ),
                )
                .toList(),
          ),
        )
        .toList();

    return saveProject(
      ProjectDraft(
        serverId: destinationServerId,
        name: newName,
        remotePath: newRemotePath,
        projectType: source.projectType,
        sshKeyId: retainedKeyId,
        connectionBehavior: source.connectionBehavior,
        notifyOnCommandComplete: source.notifyOnCommandComplete,
        shortcutGroups: draftGroups,
      ),
    );
  }

  Future<List<ProjectTemplate>> listTemplates() async {
    final custom = await _projectRepository.listCustomTemplates();
    return List<ProjectTemplate>.unmodifiable(<ProjectTemplate>[
      ...BuiltInProjectTemplates.all,
      ...custom,
    ]);
  }

  Future<ProjectTemplate?> getTemplateById(String templateId) async {
    final builtIn = BuiltInProjectTemplates.findById(templateId);
    if (builtIn != null) {
      return builtIn;
    }
    return _projectRepository.getCustomTemplateById(templateId);
  }

  Future<ProjectTemplate> saveCustomTemplate(TemplateDraft draft) async {
    if (draft.existingTemplateId != null &&
        BuiltInProjectTemplates.isBuiltInId(draft.existingTemplateId!)) {
      throw const FormatException('Built-in templates cannot be modified.');
    }
    final validation = validator.validateTemplate(draft);
    if (!validation.isValid) {
      throw ProjectValidationException(validation.errors);
    }

    final existing = draft.existingTemplateId == null
        ? null
        : await _projectRepository.getCustomTemplateById(
            draft.existingTemplateId!,
          );
    final now = _clock.now().toUtc();
    final templateId = existing?.id ?? _idGenerator.nextId();

    final groups = <TemplateShortcutGroup>[];
    for (var gIndex = 0; gIndex < draft.groups.length; gIndex++) {
      final groupDraft = draft.groups[gIndex];
      final groupId = _idGenerator.nextId();
      final items = <TemplateShortcutItem>[];
      for (var iIndex = 0; iIndex < groupDraft.items.length; iIndex++) {
        final itemDraft = groupDraft.items[iIndex];
        items.add(
          TemplateShortcutItem(
            id: _idGenerator.nextId(),
            name: itemDraft.name.trim(),
            command: itemDraft.command.trim(),
            sortOrder: iIndex,
          ),
        );
      }
      groups.add(
        TemplateShortcutGroup(
          id: groupId,
          name: groupDraft.name.trim(),
          sortOrder: gIndex,
          items: List<TemplateShortcutItem>.unmodifiable(items),
        ),
      );
    }

    final template = ProjectTemplate(
      id: templateId,
      name: draft.name.trim(),
      projectType: draft.projectType,
      description: draft.description.trim(),
      isBuiltIn: false,
      groups: List<TemplateShortcutGroup>.unmodifiable(groups),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );
    await _projectRepository.saveCustomTemplate(template);
    return template;
  }

  /// Creates a secret-free custom template copied from an existing Project's
  /// shortcut groups and commands.
  Future<ProjectTemplate> saveTemplateFromProject({
    required String projectId,
    required String name,
    String description = '',
  }) async {
    final project = await _projectRepository.getProjectById(projectId);
    if (project == null) {
      throw const FormatException('Project not found.');
    }
    final groups = await _projectRepository.listShortcutGroups(projectId);
    final draftGroups = groups
        .map(
          (group) => ShortcutGroupDraft(
            name: group.name,
            items: group.shortcuts
                .map(
                  (item) =>
                      ShortcutItemDraft(name: item.name, command: item.command),
                )
                .toList(),
          ),
        )
        .toList();

    return saveCustomTemplate(
      TemplateDraft(
        name: name,
        projectType: project.projectType,
        description: description,
        groups: draftGroups,
      ),
    );
  }

  Future<void> deleteCustomTemplate(String templateId) async {
    if (BuiltInProjectTemplates.isBuiltInId(templateId)) {
      throw const FormatException('Built-in templates cannot be deleted.');
    }
    await _projectRepository.deleteCustomTemplate(templateId);
  }
}
