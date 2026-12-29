import 'package:material_ui/material_ui.dart';

import '../../features/servers/presentation/servers_list_screen.dart';

/// Servers shell tab hosting [ServersListScreen].
///
/// Kept as a dedicated shell wrapper so router-level tests and shell branch
/// boundaries remain stable across stages.
class ServersShellView extends StatelessWidget {
  const ServersShellView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ServersListScreen();
  }
}
