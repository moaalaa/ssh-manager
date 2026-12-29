import 'package:material_ui/material_ui.dart';

import '../../features/sessions/presentation/active_sessions_screen.dart';

/// Sessions shell tab hosting [ActiveSessionsScreen].
///
/// Preserves the shell wrapper type so router tests remain stable.
class SessionsShellView extends StatelessWidget {
  const SessionsShellView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ActiveSessionsScreen();
  }
}
