import 'project.dart';
import 'project_note.dart';
import 'project_shortcut.dart';
import 'project_template.dart';

/// Persistence contract for Projects, Project Notes, Project Shortcuts, and
/// Custom secret-free Project Templates.
abstract interface class ProjectRepository {
  Future<List<Project>> listProjectsForServer(String serverId);

  Future<Project?> getProjectById(String projectId);

  Future<void> saveProjectWithShortcuts({
    required Project project,
    required List<ProjectShortcutGroup> groups,
  });

  Future<void> deleteProject(String projectId);

  Future<List<ProjectShortcutGroup>> listShortcutGroups(String projectId);

  Future<ProjectNote?> getNote(String projectId);

  Future<void> saveNote(ProjectNote note);

  Future<List<Project>> findProjectsUsingKey(String sshKeyId);

  Future<Map<String, int>> countProjectsByServer();

  Future<List<ProjectTemplate>> listCustomTemplates();

  Future<ProjectTemplate?> getCustomTemplateById(String templateId);

  Future<void> saveCustomTemplate(ProjectTemplate template);

  Future<void> deleteCustomTemplate(String templateId);
}
