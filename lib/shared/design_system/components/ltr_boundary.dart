import 'package:material_ui/material_ui.dart';

/// Forces its subtree to remain Left-to-Right regardless of the app locale.
///
/// Mandatory for the Terminal workspace (Stage 5+) and inline technical values
/// such as hostnames, POSIX paths, SSH fingerprints, and shell commands.
class LtrBoundary extends StatelessWidget {
  const LtrBoundary({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Directionality(textDirection: TextDirection.ltr, child: child);
  }
}
