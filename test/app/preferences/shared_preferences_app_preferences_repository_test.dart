import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ssh_manager/app/preferences/shared_preferences_app_preferences_repository.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/preferences/app_theme_preference.dart';
import 'package:ssh_manager/core/preferences/terminal_theme_id.dart';

void main() {
  group('SharedPreferencesAppPreferencesRepository', () {
    test('returns default preferences when storage is empty', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final repo = SharedPreferencesAppPreferencesRepository();

      expect(await repo.load(), const AppPreferences());
    });

    test('persists preferences across separate repository instances', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final writer = SharedPreferencesAppPreferencesRepository();
      const expected = AppPreferences(
        locale: AppLocale.arabic,
        themePreference: AppThemePreference.light,
        terminalTheme: TerminalThemeId.oneDark,
      );

      await writer.save(expected);

      // Simulate cold restart with a fresh repository instance.
      final reader = SharedPreferencesAppPreferencesRepository();
      expect(await reader.load(), expected);
    });

    test('recovers safely from unknown persisted enum strings', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        SharedPreferencesAppPreferencesRepository.schemaVersionKey: 1,
        SharedPreferencesAppPreferencesRepository.localeKey: 'klingon',
        SharedPreferencesAppPreferencesRepository.themePreferenceKey: 'neon',
        SharedPreferencesAppPreferencesRepository.terminalThemeKey: 'bad_theme',
      });
      final repo = SharedPreferencesAppPreferencesRepository();

      expect(await repo.load(), const AppPreferences());
    });
  });
}
