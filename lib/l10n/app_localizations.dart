import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'SSH Manager'**
  String get appTitle;

  /// Bottom navigation label for Servers tab
  ///
  /// In en, this message translates to:
  /// **'Servers'**
  String get navServers;

  /// Bottom navigation label for Sessions tab
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get navSessions;

  /// Bottom navigation label for Settings tab
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// Tooltip for the quick theme toggle button in the top app bar
  ///
  /// In en, this message translates to:
  /// **'Switch light or dark theme'**
  String get toggleThemeTooltip;

  /// Empty state title on the Servers shell screen
  ///
  /// In en, this message translates to:
  /// **'No servers configured yet'**
  String get serversEmptyTitle;

  /// Empty state description on the Servers shell screen
  ///
  /// In en, this message translates to:
  /// **'Your direct SSH servers, projects, and terminals will appear here in upcoming stages.'**
  String get serversEmptyDescription;

  /// Primary product navigation flow summary shown on the Servers shell card
  ///
  /// In en, this message translates to:
  /// **'Servers → Projects → Project Terminal'**
  String get serversFlowCaption;

  /// Empty state title on the Sessions shell screen
  ///
  /// In en, this message translates to:
  /// **'No active SSH sessions'**
  String get sessionsEmptyTitle;

  /// Empty state description on the Sessions shell screen
  ///
  /// In en, this message translates to:
  /// **'Open terminal sessions across servers and projects will be tracked here.'**
  String get sessionsEmptyDescription;

  /// Pluralized count of currently active SSH sessions
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No active sessions} =1{1 active session} other{{count} active sessions}}'**
  String activeSessionCount(int count);

  /// Heading for the language preference section
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get settingsLanguageTitle;

  /// Subtitle explaining independent language preference
  ///
  /// In en, this message translates to:
  /// **'Choose app language independently of your device setting.'**
  String get settingsLanguageSubtitle;

  /// Follow system language option
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Arabic language option
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// Heading for the application theme section
  ///
  /// In en, this message translates to:
  /// **'App Theme'**
  String get settingsAppThemeTitle;

  /// Subtitle explaining instant theme switching and persistence
  ///
  /// In en, this message translates to:
  /// **'Changes apply immediately and are saved on this device.'**
  String get settingsAppThemeSubtitle;

  /// Follow system brightness option
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// Light theme option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark theme option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Heading for the terminal color scheme section
  ///
  /// In en, this message translates to:
  /// **'Terminal Theme'**
  String get settingsTerminalThemeTitle;

  /// Subtitle explaining independent terminal theme and LTR rule
  ///
  /// In en, this message translates to:
  /// **'Independent from the app theme. Terminal content always remains LTR.'**
  String get settingsTerminalThemeSubtitle;

  /// Built-in Dark terminal theme
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get terminalThemeDark;

  /// Built-in Light terminal theme
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get terminalThemeLight;

  /// Built-in Dracula terminal theme
  ///
  /// In en, this message translates to:
  /// **'Dracula'**
  String get terminalThemeDracula;

  /// Built-in Nord terminal theme
  ///
  /// In en, this message translates to:
  /// **'Nord'**
  String get terminalThemeNord;

  /// Built-in One Dark terminal theme
  ///
  /// In en, this message translates to:
  /// **'One Dark'**
  String get terminalThemeOneDark;

  /// Caption above the terminal theme preview swatch
  ///
  /// In en, this message translates to:
  /// **'LTR preview'**
  String get terminalPreviewLabel;

  /// Title on the fallback unknown-route error screen
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get routeErrorTitle;

  /// Description on the fallback unknown-route error screen
  ///
  /// In en, this message translates to:
  /// **'The requested location could not be opened.'**
  String get routeErrorDescription;

  /// Action button returning from an invalid route to Servers
  ///
  /// In en, this message translates to:
  /// **'Back to Servers'**
  String get backToServers;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
