import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_lock/presentation/app_lock_providers.dart';
import '../../projects/domain/project_shortcut.dart';
import '../../projects/presentation/projects_providers.dart';
import '../data/drift_global_shortcut_repository.dart';
import '../domain/global_shortcut.dart';
import '../domain/global_shortcut_repository.dart';

final globalShortcutRepositoryProvider = Provider<GlobalShortcutRepository>(
  (ref) => DriftGlobalShortcutRepository(ref.watch(appDatabaseProvider)),
);

final globalShortcutGroupsProvider = FutureProvider<List<GlobalShortcutGroup>>((
  ref,
) {
  return ref.watch(globalShortcutRepositoryProvider).listGroupsWithShortcuts();
});

final projectShortcutGroupsProvider =
    FutureProvider.family<List<ProjectShortcutGroup>, String>((ref, projectId) {
      return ref.watch(projectRepositoryProvider).listShortcutGroups(projectId);
    });
