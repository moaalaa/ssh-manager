import 'package:shared_preferences/shared_preferences.dart';

import '../../core/preferences/app_locale.dart';
import '../../core/preferences/app_preferences.dart';
import '../../core/preferences/app_preferences_repository.dart';
import '../../core/preferences/app_theme_preference.dart';
import '../../core/preferences/command_risk_level.dart';
import '../../core/preferences/terminal_theme_id.dart';

/// [AppPreferencesRepository] backed by `shared_preferences`.
///
/// Stores ONLY lightweight, non-sensitive UI preferences. Relational records
/// belong in Drift (Stage 2, ADR-0008) and secrets belong in Android Keystore
/// secure storage (Stage 2, ADR-0009).
class SharedPreferencesAppPreferencesRepository
    implements AppPreferencesRepository {
  SharedPreferencesAppPreferencesRepository({this._preferences});

  static const String schemaVersionKey = 'prefs_schema_version';
  static const String localeKey = 'app_locale';
  static const String themePreferenceKey = 'app_theme';
  static const String terminalThemeKey = 'terminal_theme';
  static const String maxActiveSessionsKey = 'max_active_sessions';
  static const String hapticsEnabledKey = 'haptics_enabled';
  static const String commandRiskLevelKey = 'command_risk_level';

  SharedPreferences? _preferences;

  Future<SharedPreferences> _getPrefs() async {
    return _preferences ??= await SharedPreferences.getInstance();
  }

  @override
  Future<AppPreferences> load() async {
    final prefs = await _getPrefs();

    final rawSchemaVersion = prefs.getInt(schemaVersionKey);
    final rawLocale = prefs.getString(localeKey);
    final rawTheme = prefs.getString(themePreferenceKey);
    final rawTerminalTheme = prefs.getString(terminalThemeKey);
    final rawMaxActiveSessions = prefs.getInt(maxActiveSessionsKey);
    final rawHapticsEnabled = prefs.getBool(hapticsEnabledKey);
    final rawCommandRiskLevel = prefs.getString(commandRiskLevelKey);

    return AppPreferences(
      schemaVersion: rawSchemaVersion ?? AppPreferences.currentSchemaVersion,
      locale: _decodeEnum(rawLocale, AppLocale.fromValue, AppLocale.system),
      themePreference: _decodeEnum(
        rawTheme,
        AppThemePreference.fromValue,
        AppThemePreference.system,
      ),
      terminalTheme: _decodeEnum(
        rawTerminalTheme,
        TerminalThemeId.fromValue,
        TerminalThemeId.dark,
      ),
      maxActiveSessions: rawMaxActiveSessions == null
          ? AppPreferences.defaultMaxActiveSessions
          : AppPreferences.clampMaxActiveSessions(rawMaxActiveSessions),
      hapticsEnabled: rawHapticsEnabled ?? true,
      commandRiskLevel: _decodeEnum(
        rawCommandRiskLevel,
        CommandRiskLevel.fromValue,
        CommandRiskLevel.standard,
      ),
    );
  }

  @override
  Future<void> save(AppPreferences preferences) async {
    final prefs = await _getPrefs();
    await prefs.setInt(schemaVersionKey, preferences.schemaVersion);
    await prefs.setString(localeKey, preferences.locale.value);
    await prefs.setString(
      themePreferenceKey,
      preferences.themePreference.value,
    );
    await prefs.setString(terminalThemeKey, preferences.terminalTheme.value);
    await prefs.setInt(maxActiveSessionsKey, preferences.maxActiveSessions);
    await prefs.setBool(hapticsEnabledKey, preferences.hapticsEnabled);
    await prefs.setString(
      commandRiskLevelKey,
      preferences.commandRiskLevel.value,
    );
  }

  T _decodeEnum<T>(String? raw, T Function(String value) parser, T fallback) {
    if (raw == null) {
      return fallback;
    }
    try {
      return parser(raw);
    } on FormatException {
      // Recover safely to the documented default if a stored value is unknown
      // or corrupted after an upgrade/downgrade.
      return fallback;
    }
  }
}
