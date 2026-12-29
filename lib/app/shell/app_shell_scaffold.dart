import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/sessions/presentation/sessions_providers.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/design_system/components/app_button.dart';
import '../bootstrap/app_preferences_providers.dart';

/// Persistent 3-tab shell hosting `Servers`, `Sessions`, and `Settings`
/// (ADR-0002), with a quick 1-tap Light/Dark theme toggle in the top bar
/// (ADR-0005) and an honest app-exit warning while SSH sessions are active.
class AppShellScaffold extends ConsumerWidget {
  const AppShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  Future<void> _confirmExit(BuildContext context, int activeCount) async {
    final l10n = AppLocalizations.of(context)!;
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.exitWarningTitle),
        content: Text(l10n.exitWarningBody(activeCount)),
        actions: <Widget>[
          AppButton(
            key: const Key('exit_warning_stay_button'),
            label: l10n.exitWarningStayAction,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            key: const Key('exit_warning_close_button'),
            label: l10n.exitWarningConfirmAction,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (shouldExit == true) {
      await SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final brightness = Theme.of(context).brightness;
    final sessions =
        ref.watch(activeSessionsStreamProvider).value ??
        ref.read(sessionRegistryProvider).activeSessions;
    final hasActiveSessions = sessions.isNotEmpty;

    final title = switch (navigationShell.currentIndex) {
      0 => l10n.navServers,
      1 => l10n.navSessions,
      _ => l10n.navSettings,
    };

    return PopScope(
      canPop: !hasActiveSessions,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && hasActiveSessions) {
          _confirmExit(context, sessions.length);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          actions: <Widget>[
            IconButton(
              key: const Key('quick_theme_toggle_button'),
              tooltip: l10n.toggleThemeTooltip,
              icon: Icon(
                brightness == Brightness.dark
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
              ),
              onPressed: () {
                final platformBrightness = MediaQuery.platformBrightnessOf(
                  context,
                );
                ref
                    .read(appPreferencesControllerProvider.notifier)
                    .toggleLightDark(platformBrightness);
              },
            ),
          ],
        ),
        body: SafeArea(top: false, bottom: false, child: navigationShell),
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _onDestinationSelected,
          destinations: <NavigationDestination>[
            NavigationDestination(
              icon: const Icon(Icons.dns_outlined),
              selectedIcon: const Icon(Icons.dns),
              label: l10n.navServers,
            ),
            NavigationDestination(
              icon: const Icon(Icons.terminal_outlined),
              selectedIcon: const Icon(Icons.terminal),
              label: l10n.navSessions,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings),
              label: l10n.navSettings,
            ),
          ],
        ),
      ),
    );
  }
}
