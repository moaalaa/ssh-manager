// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SSH Manager';

  @override
  String get navServers => 'Servers';

  @override
  String get navSessions => 'Sessions';

  @override
  String get navSettings => 'Settings';

  @override
  String get toggleThemeTooltip => 'Switch light or dark theme';

  @override
  String get serversEmptyTitle => 'No servers configured yet';

  @override
  String get serversEmptyDescription =>
      'Your direct SSH servers, projects, and terminals will appear here in upcoming stages.';

  @override
  String get serversFlowCaption => 'Servers → Projects → Project Terminal';

  @override
  String get sessionsEmptyTitle => 'No active SSH sessions';

  @override
  String get sessionsEmptyDescription =>
      'Open terminal sessions across servers and projects will be tracked here.';

  @override
  String activeSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active sessions',
      one: '1 active session',
      zero: 'No active sessions',
    );
    return '$_temp0';
  }

  @override
  String get settingsLanguageTitle => 'App Language';

  @override
  String get settingsLanguageSubtitle =>
      'Choose app language independently of your device setting.';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsAppThemeTitle => 'App Theme';

  @override
  String get settingsAppThemeSubtitle =>
      'Changes apply immediately and are saved on this device.';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsTerminalThemeTitle => 'Terminal Theme';

  @override
  String get settingsTerminalThemeSubtitle =>
      'Independent from the app theme. Terminal content always remains LTR.';

  @override
  String get terminalThemeDark => 'Dark';

  @override
  String get terminalThemeLight => 'Light';

  @override
  String get terminalThemeDracula => 'Dracula';

  @override
  String get terminalThemeNord => 'Nord';

  @override
  String get terminalThemeOneDark => 'One Dark';

  @override
  String get terminalPreviewLabel => 'LTR preview';

  @override
  String get routeErrorTitle => 'Page not found';

  @override
  String get routeErrorDescription =>
      'The requested location could not be opened.';

  @override
  String get backToServers => 'Back to Servers';
}
