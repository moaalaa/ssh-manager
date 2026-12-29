import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';

import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets(
    'displays built-in templates and creates/deletes a custom template',
    (tester) async {
      await pumpSshManagerApp(
        tester,
        initialLocation: AppRoutes.templates,
        idGenerator: FakeIdGenerator(prefix: 'tpl'),
      );

      expect(find.text('Laravel'), findsOneWidget);
      expect(find.text('Node.js'), findsOneWidget);
      expect(find.text('Flutter'), findsOneWidget);
      expect(find.text('Custom'), findsOneWidget);

      await tester.tap(find.byKey(const Key('templates_add_fab')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('template_name_field')),
        'Symfony',
      );
      final saveBtn = find.byKey(const Key('template_save_button'));
      await tester.scrollUntilVisible(
        saveBtn,
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.ensureVisible(saveBtn);
      await tester.pumpAndSettle();
      await tester.tap(saveBtn);
      await tester.pumpAndSettle();

      final symfonyFinder = find.text('Symfony');
      await tester.scrollUntilVisible(
        symfonyFinder,
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(symfonyFinder, findsOneWidget);

      final deleteBtn = find.byKey(const Key('template_delete_tpl-1'));
      await tester.ensureVisible(deleteBtn);
      await tester.pumpAndSettle();
      await tester.tap(deleteBtn);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('template_delete_confirm_button')));
      await tester.pumpAndSettle();

      expect(find.text('Symfony'), findsNothing);
    },
  );
}
