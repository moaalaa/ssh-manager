import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/app/bootstrap/app_preferences_providers.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/preferences/app_theme_preference.dart';
import 'package:ssh_manager/core/preferences/terminal_theme_id.dart';

import '../../helpers/in_memory_app_preferences_repository.dart';

void main() {
  group('AppPreferencesController', () {
    test('loads initial preferences from repository', () async {
      final repo = InMemoryAppPreferencesRepository(
        initial: const AppPreferences(
          locale: AppLocale.arabic,
          themePreference: AppThemePreference.dark,
          terminalTheme: TerminalThemeId.nord,
        ),
      );
      final container = ProviderContainer.test(
        overrides: [appPreferencesRepositoryProvider.overrideWithValue(repo)],
      );

      final loaded = await container.read(
        appPreferencesControllerProvider.future,
      );

      expect(loaded.locale, AppLocale.arabic);
      expect(loaded.themePreference, AppThemePreference.dark);
      expect(loaded.terminalTheme, TerminalThemeId.nord);
      expect(repo.loadCalls, 1);
    });

    test('updates and persists locale, theme, and terminal theme', () async {
      final repo = InMemoryAppPreferencesRepository();
      final container = ProviderContainer.test(
        overrides: [appPreferencesRepositoryProvider.overrideWithValue(repo)],
      );
      await container.read(appPreferencesControllerProvider.future);
      final notifier = container.read(
        appPreferencesControllerProvider.notifier,
      );

      await notifier.setLocale(AppLocale.arabic);
      await notifier.setThemePreference(AppThemePreference.dark);
      await notifier.setTerminalTheme(TerminalThemeId.dracula);

      expect(
        container.read(appPreferencesControllerProvider).value,
        const AppPreferences(
          locale: AppLocale.arabic,
          themePreference: AppThemePreference.dark,
          terminalTheme: TerminalThemeId.dracula,
        ),
      );
      expect(repo.saveCalls, 3);
      expect(repo.stored.locale, AppLocale.arabic);
      expect(repo.stored.themePreference, AppThemePreference.dark);
      expect(repo.stored.terminalTheme, TerminalThemeId.dracula);
    });

    test('skips save when setting identical preference value', () async {
      final repo = InMemoryAppPreferencesRepository();
      final container = ProviderContainer.test(
        overrides: [appPreferencesRepositoryProvider.overrideWithValue(repo)],
      );
      await container.read(appPreferencesControllerProvider.future);

      await container
          .read(appPreferencesControllerProvider.notifier)
          .setLocale(AppLocale.system);

      expect(repo.saveCalls, 0);
    });

    test(
      'toggleLightDark resolves system brightness and flips cleanly',
      () async {
        final repo = InMemoryAppPreferencesRepository();
        final container = ProviderContainer.test(
          overrides: [appPreferencesRepositoryProvider.overrideWithValue(repo)],
        );
        await container.read(appPreferencesControllerProvider.future);
        final notifier = container.read(
          appPreferencesControllerProvider.notifier,
        );

        await notifier.toggleLightDark(Brightness.dark);
        expect(
          container
              .read(appPreferencesControllerProvider)
              .value
              ?.themePreference,
          AppThemePreference.light,
        );

        await notifier.toggleLightDark(Brightness.light);
        expect(
          container
              .read(appPreferencesControllerProvider)
              .value
              ?.themePreference,
          AppThemePreference.dark,
        );
      },
    );
  });
}
