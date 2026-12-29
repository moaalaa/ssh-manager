import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/preferences/app_theme_preference.dart';
import 'package:ssh_manager/core/preferences/terminal_theme_id.dart';
import 'package:ssh_manager/l10n/app_localizations_ar.dart';
import 'package:ssh_manager/shared/design_system/tokens/terminal_theme_tokens.dart';

import '../helpers/test_app.dart';

void main() {
  group('App shell', () {
    testWidgets(
      'quick top-bar toggle flips Light/Dark immediately and persists',
      (tester) async {
        final repo = await pumpSshManagerApp(
          tester,
          initialPreferences: const AppPreferences(
            themePreference: AppThemePreference.light,
          ),
        );

        expect(
          Theme.of(tester.element(find.byType(NavigationBar))).brightness,
          Brightness.light,
        );

        await tester.tap(find.byKey(const Key('quick_theme_toggle_button')));
        await tester.pumpAndSettle();

        expect(
          Theme.of(tester.element(find.byType(NavigationBar))).brightness,
          Brightness.dark,
        );
        expect(repo.stored.themePreference, AppThemePreference.dark);
      },
    );

    testWidgets(
      'switches to Arabic RTL independently of English device locale while keeping terminal preview LTR',
      (tester) async {
        final repo = await pumpSshManagerApp(
          tester,
          initialLocation: AppRoutes.settings,
          deviceLocale: const Locale('en'),
        );

        await tester.tap(find.byKey(const Key('locale_option_ar')));
        await tester.pumpAndSettle();

        expect(repo.stored.locale, AppLocale.arabic);
        expect(find.text('لغة التطبيق'), findsOneWidget);
        expect(
          Directionality.of(tester.element(find.text('لغة التطبيق'))),
          TextDirection.rtl,
        );

        final previewBoundary = find.byKey(
          const Key('terminal_preview_ltr_boundary'),
        );
        await tester.scrollUntilVisible(previewBoundary, 200);
        expect(
          Directionality.of(
            tester.element(
              find.descendant(
                of: previewBoundary,
                matching: find.byType(Container).first,
              ),
            ),
          ),
          TextDirection.ltr,
        );
      },
    );

    testWidgets('switches terminal theme independently of app theme', (
      tester,
    ) async {
      final repo = await pumpSshManagerApp(
        tester,
        initialLocation: AppRoutes.settings,
        initialPreferences: const AppPreferences(
          themePreference: AppThemePreference.light,
          terminalTheme: TerminalThemeId.dark,
        ),
      );

      final draculaChip = find.byKey(
        const Key('terminal_theme_option_dracula'),
      );
      await tester.scrollUntilVisible(draculaChip, 200);
      await tester.tap(draculaChip);
      await tester.pumpAndSettle();

      expect(repo.stored.terminalTheme, TerminalThemeId.dracula);
      expect(
        Theme.of(tester.element(draculaChip)).brightness,
        Brightness.light,
      );
      expect(
        Theme.of(tester.element(draculaChip))
            .extension<TerminalThemeTokens>()
            ?.id,
        TerminalThemeId.dracula,
      );
    });

    test('Arabic CLDR pluralization formats all 6 plural categories', () {
      final ar = AppLocalizationsAr();
      expect(ar.activeSessionCount(0), 'لا توجد جلسات نشطة');
      expect(ar.activeSessionCount(1), 'جلسة نشطة واحدة');
      expect(ar.activeSessionCount(2), 'جلستان نشطتان');
      expect(ar.activeSessionCount(3), '3 جلسات نشطة');
      expect(ar.activeSessionCount(11), '11 جلسة نشطة');
      expect(ar.activeSessionCount(100), '100 جلسة نشطة');
    });

    testWidgets('renders cleanly under 2.0x text scale and Reduce Motion', (
      tester,
    ) async {
      await pumpSshManagerApp(
        tester,
        initialLocation: AppRoutes.settings,
        textScaler: const TextScaler.linear(2.0),
        disableAnimations: true,
      );

      expect(tester.takeException(), isNull);
    });
  });
}
