import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/app_lock/presentation/app_lock_providers.dart';
import '../../features/app_lock/presentation/app_lock_screen.dart';
import '../../features/app_lock/presentation/app_lock_setup_screen.dart';
import '../shell/app_shell_scaffold.dart';
import '../shell/route_error_screen.dart';
import '../shell/servers_shell_view.dart';
import '../shell/sessions_shell_view.dart';
import '../shell/settings_shell_view.dart';
import 'app_routes.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Exposes a single stable [GoRouter] instance (ADR-0002).
///
/// Uses `refreshListenable` bridged from [appLockRouterRefreshProvider] so
/// App Lock transitions never recreate the router or wipe navigation history.
final goRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = ref.watch(appLockRouterRefreshProvider);
  ref.listen<AsyncValue<AppLockState>>(appLockControllerProvider, (
    previous,
    next,
  ) {
    final prevRequires = previous?.value?.requiresLockRoute;
    final nextRequires = next.value?.requiresLockRoute;
    if (prevRequires != nextRequires) {
      refreshNotifier.notify();
    }
  });
  final router = createAppRouter(
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final lockState =
          ref.read(appLockControllerProvider).value ??
          ref.read(initialAppLockStateProvider);
      if (lockState == null) {
        return null;
      }
      final location = state.uri.path;
      final isOnLock = location == AppRoutes.lock;

      if (lockState.requiresLockRoute) {
        return isOnLock ? null : AppRoutes.lock;
      }
      if (isOnLock) {
        return AppRoutes.servers;
      }
      return null;
    },
  );
  ref.onDispose(router.dispose);
  return router;
});

/// Pure factory for creating the application's [GoRouter] configuration.
///
/// Exposed separately so widget tests can pass custom `initialLocation`,
/// `refreshListenable`, and `redirect` hooks cleanly.
GoRouter createAppRouter({
  String initialLocation = AppRoutes.servers,
  Listenable? refreshListenable,
  GoRouterRedirect? redirect,
}) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: initialLocation,
    refreshListenable: refreshListenable,
    redirect: redirect,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.lock,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const _AppLockGateRoute(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShellScaffold(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.servers,
                builder: (context, state) => const ServersShellView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.sessions,
                builder: (context, state) => const SessionsShellView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsShellView(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        RouteErrorScreen(attemptedLocation: state.uri.path),
  );
}

class _AppLockGateRoute extends ConsumerWidget {
  const _AppLockGateRoute();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status =
        ref.watch(appLockControllerProvider).value?.status ??
        AppLockStatus.needsSetup;
    return switch (status) {
      AppLockStatus.needsSetup => const AppLockSetupScreen(),
      AppLockStatus.locked || AppLockStatus.unlocked => const AppLockScreen(),
    };
  }
}
