import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../shared/design_system/components/app_button.dart';
import '../../shared/design_system/components/app_empty_state.dart';
import '../../shared/design_system/components/ltr_boundary.dart';
import '../navigation/app_routes.dart';

/// Localized fallback view displayed by `go_router`'s `errorBuilder`.
class RouteErrorScreen extends StatelessWidget {
  const RouteErrorScreen({super.key, this.attemptedLocation});

  final String? attemptedLocation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locationText = attemptedLocation;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: AppEmptyState(
        icon: Icons.error_outline,
        title: l10n.routeErrorTitle,
        description: l10n.routeErrorDescription,
        action: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (locationText != null && locationText.isNotEmpty) ...<Widget>[
              LtrBoundary(
                child: Text(
                  locationText,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 16),
            ],
            AppButton(
              key: const Key('route_error_back_button'),
              label: l10n.backToServers,
              leadingIcon: Icons.arrow_back,
              onPressed: () => context.go(AppRoutes.servers),
            ),
          ],
        ),
      ),
    );
  }
}
