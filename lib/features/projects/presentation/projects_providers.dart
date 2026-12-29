import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_lock/presentation/app_lock_providers.dart';
import '../../servers/presentation/servers_providers.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../data/drift_project_repository.dart';
import '../domain/project.dart';
import '../domain/project_management_service.dart';
import '../domain/project_repository.dart';
import '../domain/project_template.dart';
import '../domain/project_validator.dart';

/// Shared Drift repository implementing [ProjectRepository],
/// `ServerProjectCountProvider`, and the Projects side of `SshKeyUsageLookup`.
final driftProjectRepositoryProvider = Provider<DriftProjectRepository>(
  (ref) => DriftProjectRepository(ref.watch(appDatabaseProvider)),
);

final projectRepositoryProvider = Provider<ProjectRepository>(
  (ref) => ref.watch(driftProjectRepositoryProvider),
);

final projectManagementServiceProvider = Provider<ProjectManagementService>((
  ref,
) {
  return ProjectManagementService(
    projectRepository: ref.watch(projectRepositoryProvider),
    keyMetadataRepository: ref.watch(sshKeyMetadataRepositoryProvider),
    idGenerator: ref.watch(idGeneratorProvider),
    clock: ref.watch(clockProvider),
  );
});

/// Loads projects for a specific server ID.
final projectsForServerProvider = FutureProvider.family<List<Project>, String>((
  ref,
  serverId,
) {
  return ref
      .watch(projectManagementServiceProvider)
      .listProjectsForServer(serverId);
});

/// Loads full details (project, note, shortcuts, key name) for a project ID.
final projectDetailsProvider = FutureProvider.family<ProjectDetails?, String>((
  ref,
  projectId,
) {
  return ref
      .watch(projectManagementServiceProvider)
      .getProjectDetails(projectId);
});

/// Coordinates built-in + custom secret-free Project Templates.
class TemplatesController extends AsyncNotifier<List<ProjectTemplate>> {
  @override
  Future<List<ProjectTemplate>> build() {
    return ref.watch(projectManagementServiceProvider).listTemplates();
  }

  Future<void> refresh() async {
    final templates = await ref
        .read(projectManagementServiceProvider)
        .listTemplates();
    if (!ref.mounted) {
      return;
    }
    state = AsyncData<List<ProjectTemplate>>(templates);
  }

  Future<ProjectTemplate> saveCustomTemplate(TemplateDraft draft) async {
    final saved = await ref
        .read(projectManagementServiceProvider)
        .saveCustomTemplate(draft);
    if (ref.mounted) {
      await refresh();
    }
    return saved;
  }

  Future<ProjectTemplate> saveFromProject({
    required String projectId,
    required String name,
    String description = '',
  }) async {
    final saved = await ref
        .read(projectManagementServiceProvider)
        .saveTemplateFromProject(
          projectId: projectId,
          name: name,
          description: description,
        );
    if (ref.mounted) {
      await refresh();
    }
    return saved;
  }

  Future<void> deleteCustomTemplate(String templateId) async {
    await ref
        .read(projectManagementServiceProvider)
        .deleteCustomTemplate(templateId);
    if (ref.mounted) {
      await refresh();
    }
  }
}

final templatesControllerProvider =
    AsyncNotifierProvider<TemplatesController, List<ProjectTemplate>>(
      TemplatesController.new,
    );

/// Refreshes project list, project details, and Servers list project counts
/// after any Project mutation.
Future<void> refreshAfterProjectChange(
  WidgetRef ref, {
  required String serverId,
  String? anotherServerId,
  String? projectId,
}) async {
  ref.invalidate(projectsForServerProvider(serverId));
  if (anotherServerId != null && anotherServerId != serverId) {
    ref.invalidate(projectsForServerProvider(anotherServerId));
  }
  if (projectId != null) {
    ref.invalidate(projectDetailsProvider(projectId));
  }
  await ref.read(serversControllerProvider.notifier).refresh();
}
