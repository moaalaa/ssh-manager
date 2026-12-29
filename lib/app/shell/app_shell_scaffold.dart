import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../bootstrap/app_preferences_providers.dart';

/// Persistent 3-tab shell hosting `Servers`, `Sessions`, and `Settings`
/// (ADR-0002), with a quick 1-tap Light/Dark theme toggle in the top bar
/// (ADR-0005).
class AppShellScaffold extends ConsumerWidget {
  const AppShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final brightness = Theme.of(context).brightness;
    final title = switch (navigationShell.currentIndex) {
      0 => l10n.navServers,
      1 => l10n.navSessions,
      _ => l10n.navSettings,
    };

    return Scaffold(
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
    );
  }
}
