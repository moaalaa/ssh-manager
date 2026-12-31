import 'app_locale.dart';
import 'app_theme_preference.dart';
import 'command_risk_level.dart';
import 'terminal_theme_id.dart';

/// Immutable, versioned non-secret UI preferences for SSH Manager.
///
/// Implements value equality (`==` and `hashCode`) so Riverpod 3 skips
/// redundant rebuilds when preferences do not change.
class AppPreferences {
  const AppPreferences({
    this.locale = AppLocale.system,
    this.themePreference = AppThemePreference.system,
    this.terminalTheme = TerminalThemeId.dark,
    this.maxActiveSessions = defaultMaxActiveSessions,
    this.hapticsEnabled = true,
    this.commandRiskLevel = CommandRiskLevel.standard,
    this.schemaVersion = currentSchemaVersion,
  });

  static const int currentSchemaVersion = 1;
  static const int defaultMaxActiveSessions = 5;
  static const int minMaxActiveSessions = 1;
  static const int maxMaxActiveSessions = 15;

  final AppLocale locale;
  final AppThemePreference themePreference;
  final TerminalThemeId terminalTheme;
  final int maxActiveSessions;
  final bool hapticsEnabled;
  final CommandRiskLevel commandRiskLevel;
  final int schemaVersion;

  static int clampMaxActiveSessions(int value) =>
      value.clamp(minMaxActiveSessions, maxMaxActiveSessions);

  AppPreferences copyWith({
    AppLocale? locale,
    AppThemePreference? themePreference,
    TerminalThemeId? terminalTheme,
    int? maxActiveSessions,
    bool? hapticsEnabled,
    CommandRiskLevel? commandRiskLevel,
    int? schemaVersion,
  }) {
    return AppPreferences(
      locale: locale ?? this.locale,
      themePreference: themePreference ?? this.themePreference,
      terminalTheme: terminalTheme ?? this.terminalTheme,
      maxActiveSessions: maxActiveSessions == null
          ? this.maxActiveSessions
          : clampMaxActiveSessions(maxActiveSessions),
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      commandRiskLevel: commandRiskLevel ?? this.commandRiskLevel,
      schemaVersion: schemaVersion ?? this.schemaVersion,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'schemaVersion': schemaVersion,
      'locale': locale.value,
      'themePreference': themePreference.value,
      'terminalTheme': terminalTheme.value,
      'maxActiveSessions': maxActiveSessions,
      'hapticsEnabled': hapticsEnabled,
      'commandRiskLevel': commandRiskLevel.value,
    };
  }

  factory AppPreferences.fromJson(Map<String, Object?> json) {
    final Object? rawSchemaVersion = json['schemaVersion'];
    final int schemaVersion;
    if (rawSchemaVersion == null) {
      schemaVersion = currentSchemaVersion;
    } else if (rawSchemaVersion is int) {
      schemaVersion = rawSchemaVersion;
    } else {
      throw FormatException(
        'Expected int for schemaVersion, got ${rawSchemaVersion.runtimeType}',
      );
    }

    final Object? rawLocale = json['locale'];
    final AppLocale locale;
    if (rawLocale == null) {
      locale = AppLocale.system;
    } else if (rawLocale is String) {
      locale = AppLocale.fromValue(rawLocale);
    } else {
      throw FormatException(
        'Expected String for locale, got ${rawLocale.runtimeType}',
      );
    }

    final Object? rawThemePreference = json['themePreference'];
    final AppThemePreference themePreference;
    if (rawThemePreference == null) {
      themePreference = AppThemePreference.system;
    } else if (rawThemePreference is String) {
      themePreference = AppThemePreference.fromValue(rawThemePreference);
    } else {
      throw FormatException(
        'Expected String for themePreference, got '
        '${rawThemePreference.runtimeType}',
      );
    }

    final Object? rawTerminalTheme = json['terminalTheme'];
    final TerminalThemeId terminalTheme;
    if (rawTerminalTheme == null) {
      terminalTheme = TerminalThemeId.dark;
    } else if (rawTerminalTheme is String) {
      terminalTheme = TerminalThemeId.fromValue(rawTerminalTheme);
    } else {
      throw FormatException(
        'Expected String for terminalTheme, got '
        '${rawTerminalTheme.runtimeType}',
      );
    }

    final Object? rawMaxActiveSessions = json['maxActiveSessions'];
    final int maxActiveSessions;
    if (rawMaxActiveSessions == null) {
      maxActiveSessions = defaultMaxActiveSessions;
    } else if (rawMaxActiveSessions is int) {
      maxActiveSessions = clampMaxActiveSessions(rawMaxActiveSessions);
    } else {
      throw FormatException(
        'Expected int for maxActiveSessions, got '
        '${rawMaxActiveSessions.runtimeType}',
      );
    }

    final Object? rawHapticsEnabled = json['hapticsEnabled'];
    final bool hapticsEnabled;
    if (rawHapticsEnabled == null) {
      hapticsEnabled = true;
    } else if (rawHapticsEnabled is bool) {
      hapticsEnabled = rawHapticsEnabled;
    } else {
      throw FormatException(
        'Expected bool for hapticsEnabled, got '
        '${rawHapticsEnabled.runtimeType}',
      );
    }

    final Object? rawCommandRiskLevel = json['commandRiskLevel'];
    final CommandRiskLevel commandRiskLevel;
    if (rawCommandRiskLevel == null) {
      commandRiskLevel = CommandRiskLevel.standard;
    } else if (rawCommandRiskLevel is String) {
      commandRiskLevel = CommandRiskLevel.fromValue(rawCommandRiskLevel);
    } else {
      throw FormatException(
        'Expected String for commandRiskLevel, got '
        '${rawCommandRiskLevel.runtimeType}',
      );
    }

    return AppPreferences(
      locale: locale,
      themePreference: themePreference,
      terminalTheme: terminalTheme,
      maxActiveSessions: maxActiveSessions,
      hapticsEnabled: hapticsEnabled,
      commandRiskLevel: commandRiskLevel,
      schemaVersion: schemaVersion,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AppPreferences &&
            other.locale == locale &&
            other.themePreference == themePreference &&
            other.terminalTheme == terminalTheme &&
            other.maxActiveSessions == maxActiveSessions &&
            other.hapticsEnabled == hapticsEnabled &&
            other.commandRiskLevel == commandRiskLevel &&
            other.schemaVersion == schemaVersion);
  }

  @override
  int get hashCode => Object.hash(
    locale,
    themePreference,
    terminalTheme,
    maxActiveSessions,
    hapticsEnabled,
    commandRiskLevel,
    schemaVersion,
  );
}
