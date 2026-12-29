import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/app/shell/route_error_screen.dart';
import 'package:ssh_manager/app/shell/servers_shell_view.dart';
import 'package:ssh_manager/app/shell/sessions_shell_view.dart';
import 'package:ssh_manager/app/shell/settings_shell_view.dart';

import '../../helpers/test_app.dart';

void main() {
  group('App router', () {
    testWidgets('opens on /servers and switches all 3 shell branches cleanly', (
      tester,
    ) async {
      await pumpSshManagerApp(tester);
      expect(find.byType(ServersShellView), findsOneWidget);

      await tester.tap(find.text('Sessions'));
      await tester.pumpAndSettle();
      expect(find.byType(SessionsShellView), findsOneWidget);

      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(find.byType(SettingsShellView), findsOneWidget);

      await tester.tap(find.text('Servers'));
      await tester.pumpAndSettle();
      expect(find.byType(ServersShellView), findsOneWidget);
    });

    testWidgets(
      'unknown route renders localized error screen and recovers to /servers',
      (tester) async {
        await pumpSshManagerApp(tester, initialLocation: '/does-not-exist');
        expect(find.byType(RouteErrorScreen), findsOneWidget);
        expect(find.text('Page not found'), findsOneWidget);
        expect(find.text('/does-not-exist'), findsOneWidget);

        await tester.tap(find.byKey(const Key('route_error_back_button')));
        await tester.pumpAndSettle();
        expect(find.byType(ServersShellView), findsOneWidget);
      },
    );

    testWidgets(
      'native modal dialog opens and closes without replacing route',
      (tester) async {
        await pumpSshManagerApp(tester, initialLocation: AppRoutes.servers);

        final context = tester.element(find.byType(ServersShellView));
        showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text('Local Overlay'),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Local Overlay'), findsOneWidget);

        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();
        expect(find.text('Local Overlay'), findsNothing);
        expect(find.byType(ServersShellView), findsOneWidget);
      },
    );
  });
}
