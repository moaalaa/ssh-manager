import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/shared/design_system/components/app_button.dart';
import 'package:ssh_manager/shared/design_system/components/app_empty_state.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets(
    'AppEmptyState handles 2.0x text scaling and Arabic RTL without overflow',
    (tester) async {
      await pumpThemedWidget(
        tester,
        AppEmptyState(
          icon: Icons.dns_outlined,
          title: 'لا توجد خوادم مضافة بعد',
          description: 'ستظهر خوادم SSH المباشرة ومشاريعك والطرفيات هنا في المراحل القادمة.',
          action: AppButton(label: 'العودة', onPressed: () {}),
        ),
        locale: const Locale('ar'),
        textScaler: const TextScaler.linear(2.0),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('لا توجد خوادم مضافة بعد'), findsOneWidget);
      expect(find.text('العودة'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.byType(AppEmptyState))),
        TextDirection.rtl,
      );
    },
  );
}
