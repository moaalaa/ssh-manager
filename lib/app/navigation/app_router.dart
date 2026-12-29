import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../shell/app_shell_scaffold.dart';
import '../shell/route_error_screen.dart';
import '../shell/servers_shell_view.dart';
import '../shell/sessions_shell_view.dart';
import '../shell/settings_shell_view.dart';
import 'app_routes.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Exposes a single stable [GoRouter] instance (ADR-0002).
///
/// When Stage 2 adds App Lock redirect gating (and Stage 8 adds onboarding),
/// attach a `refreshListenable` here instead of `ref.watch`ing volatile state,
/// so navigation history is never recreated on state changes.
final goRouterProvider = Provider<GoRouter>((ref) {
  final router = createAppRouter();
  ref.onDispose(router.dispose);
  return router;
});

/// Pure factory for creating the application's [GoRouter] configuration.
///
/// Exposed separately so widget tests can pass custom `initialLocation` values
/// (for example to verify unknown-route fallback handling).
GoRouter createAppRouter({String initialLocation = AppRoutes.servers}) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: initialLocation,
    routes: <RouteBase>[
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
