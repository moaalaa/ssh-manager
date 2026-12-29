import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/shared/design_system/components/app_button.dart';

import '../../helpers/test_app.dart';

void main() {
  group('AppButton', () {
    testWidgets('maintains 48dp height parity between primary and outlined', (
      tester,
    ) async {
      await pumpThemedWidget(
        tester,
        Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppButton(
              key: const Key('primary_btn'),
              label: 'Connect',
              onPressed: () {},
            ),
            const SizedBox(height: 12),
            AppButton(
              key: const Key('outlined_btn'),
              label: 'Connect',
              variant: AppButtonVariant.outlined,
              onPressed: () {},
            ),
          ],
        ),
      );

      final primarySize = tester.getSize(find.byKey(const Key('primary_btn')));
      final outlinedSize = tester.getSize(
        find.byKey(const Key('outlined_btn')),
      );

      expect(primarySize.height, 48);
      expect(outlinedSize.height, 48);
    });

    testWidgets('uses asymmetric padding and reduced icon-side padding', (
      tester,
    ) async {
      await pumpThemedWidget(
        tester,
        AppButton(label: 'Save', leadingIcon: Icons.check, onPressed: () {}),
      );

      final paddingWidget = tester.widget<Padding>(
        find
            .descendant(
              of: find.byType(AppButton),
              matching: find.byType(Padding),
            )
            .first,
      );
      expect(
        paddingWidget.padding,
        const EdgeInsetsDirectional.fromSTEB(16, 12, 24, 12),
      );
    });

    testWidgets(
      'scales down immediately on touch down and respects Reduce Motion',
      (tester) async {
        await pumpThemedWidget(
          tester,
          AppButton(label: 'Tap', onPressed: () {}),
          disableAnimations: false,
        );

        final gesture = await tester.startGesture(
          tester.getCenter(find.byType(AppButton)),
        );
        await tester.pump();
        expect(
          tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
          lessThan(1.0),
        );
        await gesture.up();
        await tester.pumpAndSettle();
        expect(
          tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
          1.0,
        );

        await pumpThemedWidget(
          tester,
          AppButton(label: 'Tap', onPressed: () {}),
          disableAnimations: true,
        );
        final reducedGesture = await tester.startGesture(
          tester.getCenter(find.byType(AppButton)),
        );
        await tester.pump();
        expect(
          tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
          1.0,
        );
        await reducedGesture.up();
      },
    );

    testWidgets(
      'disables tap while loading and invokes callback when enabled',
      (tester) async {
        var taps = 0;
        await pumpThemedWidget(
          tester,
          AppButton(
            label: 'Connecting',
            isLoading: true,
            onPressed: () => taps++,
          ),
          settle: false,
        );
        await tester.tap(find.byType(AppButton));
        expect(taps, 0);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);

        await pumpThemedWidget(
          tester,
          AppButton(label: 'Retry', onPressed: () => taps++),
          locale: const Locale('ar'),
        );
        await tester.tap(find.byType(AppButton));
        expect(taps, 1);
      },
    );
  });
}
