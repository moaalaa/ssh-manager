import 'connection_behavior.dart';
import 'project_shortcut.dart';
import 'project_type.dart';

/// Field-level validation codes for Project and Template forms.
enum ProjectValidationErrorCode {
  serverRequired('server_required'),
  nameRequired('name_required'),
  nameTooLong('name_too_long'),
  remotePathRequired('remote_path_required'),
  remotePathInvalid('remote_path_invalid'),
  shortcutGroupNameRequired('shortcut_group_name_required'),
  shortcutNameRequired('shortcut_name_required'),
  shortcutCommandRequired('shortcut_command_required'),
  shortcutCommandMultiline('shortcut_command_multiline');

  const ProjectValidationErrorCode(this.value);

  final String value;
}

/// Draft payload for creating or updating a Project.
class ProjectDraft {
  const ProjectDraft({
    this.existingProjectId,
    required this.serverId,
    required this.name,
    required this.remotePath,
    required this.projectType,
    this.sshKeyId,
    this.connectionBehavior = ConnectionBehavior.manual,
    this.notifyOnCommandComplete = true,
    this.shortcutGroups = const <ShortcutGroupDraft>[],
  });

  final String? existingProjectId;
  final String serverId;
  final String name;
  final String remotePath;
  final ProjectType projectType;
  final String? sshKeyId;
  final ConnectionBehavior connectionBehavior;
  final bool notifyOnCommandComplete;
  final List<ShortcutGroupDraft> shortcutGroups;
}

/// Draft payload for creating or updating a custom secret-free Template.
class TemplateDraft {
  const TemplateDraft({
    this.existingTemplateId,
    required this.name,
    required this.projectType,
    this.description = '',
    this.groups = const <ShortcutGroupDraft>[],
  });

  final String? existingTemplateId;
  final String name;
  final ProjectType projectType;
  final String description;
  final List<ShortcutGroupDraft> groups;
}

class ProjectValidationResult {
  const ProjectValidationResult(this.errors);

  final Set<ProjectValidationErrorCode> errors;

  bool get isValid => errors.isEmpty;
}

/// Pure-Dart validator for [ProjectDraft] and [TemplateDraft].
class ProjectValidator {
  const ProjectValidator();

  static const int maxNameLength = 100;

  ProjectValidationResult validateProject(ProjectDraft draft) {
    final errors = <ProjectValidationErrorCode>{};

    if (draft.serverId.trim().isEmpty) {
      errors.add(ProjectValidationErrorCode.serverRequired);
    }
    _validateName(draft.name, errors);

    final path = draft.remotePath.trim();
    if (path.isEmpty) {
      errors.add(ProjectValidationErrorCode.remotePathRequired);
    } else if (path.contains('\n') ||
        path.contains('\r') ||
        path.contains('\x00')) {
      errors.add(ProjectValidationErrorCode.remotePathInvalid);
    }

    _validateGroups(draft.shortcutGroups, errors);
    return ProjectValidationResult(
      Set<ProjectValidationErrorCode>.unmodifiable(errors),
    );
  }

  ProjectValidationResult validateTemplate(TemplateDraft draft) {
    final errors = <ProjectValidationErrorCode>{};
    _validateName(draft.name, errors);
    _validateGroups(draft.groups, errors);
    return ProjectValidationResult(
      Set<ProjectValidationErrorCode>.unmodifiable(errors),
    );
  }

  void _validateName(String rawName, Set<ProjectValidationErrorCode> errors) {
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) {
      errors.add(ProjectValidationErrorCode.nameRequired);
    } else if (trimmed.length > maxNameLength) {
      errors.add(ProjectValidationErrorCode.nameTooLong);
    }
  }

  void _validateGroups(
    List<ShortcutGroupDraft> groups,
    Set<ProjectValidationErrorCode> errors,
  ) {
    for (final group in groups) {
      if (group.name.trim().isEmpty) {
        errors.add(ProjectValidationErrorCode.shortcutGroupNameRequired);
      }
      for (final item in group.items) {
        if (item.name.trim().isEmpty) {
          errors.add(ProjectValidationErrorCode.shortcutNameRequired);
        }
        final command = item.command.trim();
        if (command.isEmpty) {
          errors.add(ProjectValidationErrorCode.shortcutCommandRequired);
        } else if (command.contains('\n') || command.contains('\r')) {
          errors.add(ProjectValidationErrorCode.shortcutCommandMultiline);
        }
      }
    }
  }
}
