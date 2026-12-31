import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/preferences/app_theme_preference.dart';
import 'package:ssh_manager/core/preferences/command_risk_level.dart';
import 'package:ssh_manager/core/preferences/terminal_theme_id.dart';

void main() {
  group('AppLocale', () {
    test('round-trips every enum value via explicit string value', () {
      for (final locale in AppLocale.values) {
        expect(AppLocale.fromValue(locale.value), locale);
      }
      expect(AppLocale.system.value, 'system');
      expect(AppLocale.english.value, 'en');
      expect(AppLocale.arabic.value, 'ar');
    });

    test('throws FormatException on unknown value', () {
      expect(() => AppLocale.fromValue('fr'), throwsFormatException);
      expect(() => AppLocale.fromValue(''), throwsFormatException);
    });
  });

  group('resolveLanguageCode', () {
    test('explicit preferences override device language', () {
      expect(resolveLanguageCode(AppLocale.english, 'ar'), 'en');
      expect(resolveLanguageCode(AppLocale.arabic, 'en'), 'ar');
      expect(resolveLanguageCode(AppLocale.arabic, 'fr'), 'ar');
    });

    test('system resolves Arabic locales to ar and others to en', () {
      expect(resolveLanguageCode(AppLocale.system, 'ar'), 'ar');
      expect(resolveLanguageCode(AppLocale.system, 'ar_EG'), 'ar');
      expect(resolveLanguageCode(AppLocale.system, 'AR'), 'ar');
      expect(resolveLanguageCode(AppLocale.system, 'en'), 'en');
      expect(resolveLanguageCode(AppLocale.system, 'de'), 'en');
    });
  });

  group('AppThemePreference', () {
    test('round-trips every enum value and rejects unknown values', () {
      for (final pref in AppThemePreference.values) {
        expect(AppThemePreference.fromValue(pref.value), pref);
      }
      expect(
        () => AppThemePreference.fromValue('sepia'),
        throwsFormatException,
      );
    });
  });

  group('TerminalThemeId', () {
    test('round-trips all 5 built-in terminal themes', () {
      expect(TerminalThemeId.values.length, 5);
      for (final id in TerminalThemeId.values) {
        expect(TerminalThemeId.fromValue(id.value), id);
      }
      expect(TerminalThemeId.oneDark.value, 'one_dark');
      expect(() => TerminalThemeId.fromValue('monokai'), throwsFormatException);
    });
  });

  group('AppPreferences', () {
    test('serializes and deserializes round-trip', () {
      const prefs = AppPreferences(
        locale: AppLocale.arabic,
        themePreference: AppThemePreference.dark,
        terminalTheme: TerminalThemeId.dracula,
        schemaVersion: 1,
      );

      final json = prefs.toJson();
      expect(json, <String, Object?>{
        'schemaVersion': 1,
        'locale': 'ar',
        'themePreference': 'dark',
        'terminalTheme': 'dracula',
        'maxActiveSessions': 5,
        'hapticsEnabled': true,
        'commandRiskLevel': 'standard',
      });
      expect(AppPreferences.fromJson(json), prefs);
    });

    test('applies documented defaults when optional keys are omitted', () {
      final decoded = AppPreferences.fromJson(const <String, Object?>{});
      expect(decoded, const AppPreferences());
    });

    test('throws FormatException on invalid field types or unknown enums', () {
      expect(
        () => AppPreferences.fromJson(const <String, Object?>{
          'schemaVersion': '1',
        }),
        throwsFormatException,
      );
      expect(
        () => AppPreferences.fromJson(const <String, Object?>{'locale': 42}),
        throwsFormatException,
      );
      expect(
        () => AppPreferences.fromJson(const <String, Object?>{
          'themePreference': true,
        }),
        throwsFormatException,
      );
      expect(
        () => AppPreferences.fromJson(const <String, Object?>{
          'terminalTheme': 'unknown',
        }),
        throwsFormatException,
      );
      expect(
        () => AppPreferences.fromJson(const <String, Object?>{
          'maxActiveSessions': '5',
        }),
        throwsFormatException,
      );
      expect(
        AppPreferences.fromJson(const <String, Object?>{
          'maxActiveSessions': 99,
        }).maxActiveSessions,
        AppPreferences.maxMaxActiveSessions,
      );
      expect(
        AppPreferences.fromJson(const <String, Object?>{'maxActiveSessions': 0})
            .maxActiveSessions,
        AppPreferences.minMaxActiveSessions,
      );
      expect(
        () => AppPreferences.fromJson(const <String, Object?>{
          'hapticsEnabled': 'yes',
        }),
        throwsFormatException,
      );
      expect(
        () => AppPreferences.fromJson(const <String, Object?>{
          'commandRiskLevel': 'extreme',
        }),
        throwsFormatException,
      );
      expect(
        CommandRiskLevel.fromValue('high_only'),
        CommandRiskLevel.highOnly,
      );
    });

    test('supports copyWith and value equality', () {
      const base = AppPreferences();
      final updated = base.copyWith(
        locale: AppLocale.english,
        terminalTheme: TerminalThemeId.nord,
      );
      const equivalent = AppPreferences(
        locale: AppLocale.english,
        terminalTheme: TerminalThemeId.nord,
      );

      expect(updated, equivalent);
      expect(updated.hashCode, equivalent.hashCode);
      expect(updated == base, isFalse);
    });
  });
}
