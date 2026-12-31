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

  /// App bar title on the mandatory App Lock setup screen
  ///
  /// In en, this message translates to:
  /// **'Set Up App Lock'**
  String get appLockSetupTitle;

  /// Heading on the mandatory App Lock setup screen
  ///
  /// In en, this message translates to:
  /// **'Protect your SSH manager'**
  String get appLockSetupHeading;

  /// Explanation on the mandatory App Lock setup screen
  ///
  /// In en, this message translates to:
  /// **'Create a 4–8 digit fallback PIN before using the app. Screenshots are blocked on this screen.'**
  String get appLockSetupSubtitle;

  /// App bar title on the unlock screen
  ///
  /// In en, this message translates to:
  /// **'App Locked'**
  String get appLockUnlockTitle;

  /// Heading on the unlock screen
  ///
  /// In en, this message translates to:
  /// **'Unlock SSH Manager'**
  String get appLockUnlockHeading;

  /// Subtitle on the unlock screen
  ///
  /// In en, this message translates to:
  /// **'Authenticate to access your servers and terminal settings.'**
  String get appLockUnlockSubtitle;

  /// Label for PIN input field
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get appLockPinLabel;

  /// Hint for PIN input field
  ///
  /// In en, this message translates to:
  /// **'4 to 8 digits'**
  String get appLockPinHint;

  /// Label for confirm PIN input field
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get appLockConfirmPinLabel;

  /// Tooltip for revealing an obscured secret field
  ///
  /// In en, this message translates to:
  /// **'Temporarily reveal value'**
  String get secretRevealTooltip;

  /// Tooltip for hiding a revealed secret field
  ///
  /// In en, this message translates to:
  /// **'Hide value'**
  String get secretHideTooltip;

  /// Title for enabling biometric unlock
  ///
  /// In en, this message translates to:
  /// **'Enable biometric unlock'**
  String get appLockBiometricsToggleTitle;

  /// Subtitle for enabling biometric unlock
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint or face unlock alongside your PIN.'**
  String get appLockBiometricsToggleSubtitle;

  /// Heading for inactivity auto-lock timeout choices
  ///
  /// In en, this message translates to:
  /// **'Auto-lock after inactivity'**
  String get appLockTimeoutTitle;

  /// Auto-lock immediately on backgrounding
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get lockTimeoutImmediately;

  /// Auto-lock after 30 seconds
  ///
  /// In en, this message translates to:
  /// **'30 seconds'**
  String get lockTimeout30Seconds;

  /// Auto-lock after 1 minute
  ///
  /// In en, this message translates to:
  /// **'1 minute'**
  String get lockTimeout1Minute;

  /// Auto-lock after 5 minutes
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get lockTimeout5Minutes;

  /// Auto-lock after 15 minutes
  ///
  /// In en, this message translates to:
  /// **'15 minutes'**
  String get lockTimeout15Minutes;

  /// Submit button on App Lock setup screen
  ///
  /// In en, this message translates to:
  /// **'Enable App Lock'**
  String get appLockSetupSubmit;

  /// Unlock button label using PIN
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get appLockUnlockAction;

  /// Button label to trigger biometric authentication
  ///
  /// In en, this message translates to:
  /// **'Use Biometrics'**
  String get appLockBiometricAction;

  /// System biometric prompt reason
  ///
  /// In en, this message translates to:
  /// **'Authenticate to unlock SSH Manager'**
  String get appLockBiometricReason;

  /// Button in Settings to immediately lock the app
  ///
  /// In en, this message translates to:
  /// **'Lock Now'**
  String get appLockNowAction;

  /// Validation error for invalid PIN format
  ///
  /// In en, this message translates to:
  /// **'PIN must be 4 to 8 digits.'**
  String get appLockErrorInvalidPin;

  /// Validation error when confirm PIN does not match
  ///
  /// In en, this message translates to:
  /// **'PIN entries do not match.'**
  String get appLockErrorPinMismatch;

  /// Error shown after an incorrect PIN attempt
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN. Please try again.'**
  String get appLockErrorIncorrectPin;

  /// Cooldown message after repeated failed PIN attempts
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. Try again in {seconds} seconds.'**
  String appLockErrorLockedOut(int seconds);

  /// Error shown when biometric unlock fails
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication failed. Use your PIN instead.'**
  String get appLockErrorBiometricFailed;

  /// Error shown when biometrics cannot be used
  ///
  /// In en, this message translates to:
  /// **'Biometrics are unavailable on this device. Use your PIN instead.'**
  String get appLockErrorBiometricUnavailable;

  /// Heading for the App Lock card in Settings
  ///
  /// In en, this message translates to:
  /// **'App Lock'**
  String get settingsAppLockTitle;

  /// Subtitle for the App Lock card in Settings
  ///
  /// In en, this message translates to:
  /// **'Control inactivity lock timeout and biometric unlock.'**
  String get settingsAppLockSubtitle;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get actionAdd;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get actionClearFilters;

  /// No description provided for @settingsKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'SSH Key Library'**
  String get settingsKeysTitle;

  /// No description provided for @settingsKeysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import, replace, inspect usage, and securely delete private keys.'**
  String get settingsKeysSubtitle;

  /// No description provided for @settingsKeysAction.
  ///
  /// In en, this message translates to:
  /// **'Manage Keys'**
  String get settingsKeysAction;

  /// No description provided for @serversAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add Server'**
  String get serversAddAction;

  /// No description provided for @serversImportConfigAction.
  ///
  /// In en, this message translates to:
  /// **'Import Config'**
  String get serversImportConfigAction;

  /// No description provided for @serversManageGroupsTagsAction.
  ///
  /// In en, this message translates to:
  /// **'Groups & Tags'**
  String get serversManageGroupsTagsAction;

  /// No description provided for @serversSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search name, host, user, or tag'**
  String get serversSearchHint;

  /// No description provided for @serversEmptyTitleV2.
  ///
  /// In en, this message translates to:
  /// **'No servers yet'**
  String get serversEmptyTitleV2;

  /// No description provided for @serversEmptyDescriptionV2.
  ///
  /// In en, this message translates to:
  /// **'Add a direct SSH server or import an OpenSSH config file to get started.'**
  String get serversEmptyDescriptionV2;

  /// No description provided for @serversFilteredEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching servers'**
  String get serversFilteredEmptyTitle;

  /// No description provided for @serversFilteredEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Adjust your search or clear active group and tag filters.'**
  String get serversFilteredEmptyDescription;

  /// No description provided for @serverStatusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get serverStatusDisconnected;

  /// No description provided for @serverStatusConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get serverStatusConnecting;

  /// No description provided for @serverStatusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get serverStatusConnected;

  /// No description provided for @serverStatusReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting'**
  String get serverStatusReconnecting;

  /// No description provided for @serverStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get serverStatusFailed;

  /// Pluralized count of projects associated with a server
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 projects} =1{1 project} other{{count} projects}}'**
  String projectCount(int count);

  /// No description provided for @serverFormAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Server'**
  String get serverFormAddTitle;

  /// No description provided for @serverFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Server'**
  String get serverFormEditTitle;

  /// No description provided for @serverFieldNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Server name'**
  String get serverFieldNameLabel;

  /// No description provided for @serverFieldHostLabel.
  ///
  /// In en, this message translates to:
  /// **'Host or IP address'**
  String get serverFieldHostLabel;

  /// No description provided for @serverFieldPortLabel.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get serverFieldPortLabel;

  /// No description provided for @serverFieldUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get serverFieldUsernameLabel;

  /// No description provided for @serverFieldAuthMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Authentication method'**
  String get serverFieldAuthMethodLabel;

  /// No description provided for @authMethodPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authMethodPassword;

  /// No description provided for @authMethodPrivateKey.
  ///
  /// In en, this message translates to:
  /// **'Private key'**
  String get authMethodPrivateKey;

  /// No description provided for @serverFieldPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'SSH password'**
  String get serverFieldPasswordLabel;

  /// No description provided for @serverFieldPasswordSavedHint.
  ///
  /// In en, this message translates to:
  /// **'A password is already saved. Leave blank to keep it.'**
  String get serverFieldPasswordSavedHint;

  /// No description provided for @serverFieldKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'SSH private key'**
  String get serverFieldKeyLabel;

  /// No description provided for @serverFieldKeyNoneOption.
  ///
  /// In en, this message translates to:
  /// **'Select a key from the library'**
  String get serverFieldKeyNoneOption;

  /// No description provided for @serverFieldNoKeysHint.
  ///
  /// In en, this message translates to:
  /// **'No SSH keys imported yet.'**
  String get serverFieldNoKeysHint;

  /// No description provided for @serverFieldGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Group (optional)'**
  String get serverFieldGroupLabel;

  /// No description provided for @serverFieldNoGroupOption.
  ///
  /// In en, this message translates to:
  /// **'No group'**
  String get serverFieldNoGroupOption;

  /// No description provided for @serverFieldTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get serverFieldTagsLabel;

  /// No description provided for @serverFieldNoTagsHint.
  ///
  /// In en, this message translates to:
  /// **'No tags created yet.'**
  String get serverFieldNoTagsHint;

  /// No description provided for @serverTestConnectionAction.
  ///
  /// In en, this message translates to:
  /// **'Test Connection'**
  String get serverTestConnectionAction;

  /// No description provided for @serverTestingConnection.
  ///
  /// In en, this message translates to:
  /// **'Testing direct SSH connection...'**
  String get serverTestingConnection;

  /// No description provided for @serverTestSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Connection and authentication succeeded.'**
  String get serverTestSucceeded;

  /// No description provided for @serverTestFailedPrefix.
  ///
  /// In en, this message translates to:
  /// **'Connection test failed'**
  String get serverTestFailedPrefix;

  /// No description provided for @serverTestFailedAuth.
  ///
  /// In en, this message translates to:
  /// **'Authentication was rejected by the server.'**
  String get serverTestFailedAuth;

  /// No description provided for @serverTestFailedPassphrase.
  ///
  /// In en, this message translates to:
  /// **'A passphrase is required to unlock the selected key.'**
  String get serverTestFailedPassphrase;

  /// No description provided for @serverTestFailedInvalidKey.
  ///
  /// In en, this message translates to:
  /// **'The selected private key could not be read.'**
  String get serverTestFailedInvalidKey;

  /// No description provided for @serverTestFailedRefused.
  ///
  /// In en, this message translates to:
  /// **'Connection was refused by the server.'**
  String get serverTestFailedRefused;

  /// No description provided for @serverTestFailedUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Host could not be reached from this device.'**
  String get serverTestFailedUnreachable;

  /// No description provided for @serverTestFailedTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out.'**
  String get serverTestFailedTimeout;

  /// No description provided for @serverTestFailedProtocol.
  ///
  /// In en, this message translates to:
  /// **'SSH protocol error occurred.'**
  String get serverTestFailedProtocol;

  /// No description provided for @serverTestFailedUntrusted.
  ///
  /// In en, this message translates to:
  /// **'Connection cancelled because the host key was not trusted.'**
  String get serverTestFailedUntrusted;

  /// No description provided for @serverTestFailedChanged.
  ///
  /// In en, this message translates to:
  /// **'Connection blocked because the host fingerprint changed.'**
  String get serverTestFailedChanged;

  /// No description provided for @serverTestFailedUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unable to complete the connection test.'**
  String get serverTestFailedUnknown;

  /// No description provided for @serverTestUnsavedNote.
  ///
  /// In en, this message translates to:
  /// **'Testing never saves unsaved server details.'**
  String get serverTestUnsavedNote;

  /// No description provided for @serverErrorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a server name.'**
  String get serverErrorNameRequired;

  /// No description provided for @serverErrorNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Server name must be 100 characters or fewer.'**
  String get serverErrorNameTooLong;

  /// No description provided for @serverErrorHostRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a host or IP address.'**
  String get serverErrorHostRequired;

  /// No description provided for @serverErrorHostInvalid.
  ///
  /// In en, this message translates to:
  /// **'Host cannot contain spaces or control characters.'**
  String get serverErrorHostInvalid;

  /// No description provided for @serverErrorPortInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a port between 1 and 65535.'**
  String get serverErrorPortInvalid;

  /// No description provided for @serverErrorUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a username.'**
  String get serverErrorUsernameRequired;

  /// No description provided for @serverErrorUsernameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Username cannot contain spaces or control characters.'**
  String get serverErrorUsernameInvalid;

  /// No description provided for @serverErrorPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an SSH password.'**
  String get serverErrorPasswordRequired;

  /// No description provided for @serverErrorSshKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Select an SSH private key.'**
  String get serverErrorSshKeyRequired;

  /// No description provided for @serverDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Server Details'**
  String get serverDetailsTitle;

  /// No description provided for @serverDetailsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Server not found.'**
  String get serverDetailsNotFound;

  /// No description provided for @serverDetailsEndpointLabel.
  ///
  /// In en, this message translates to:
  /// **'Endpoint'**
  String get serverDetailsEndpointLabel;

  /// No description provided for @serverDetailsAuthLabel.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get serverDetailsAuthLabel;

  /// No description provided for @serverDetailsGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get serverDetailsGroupLabel;

  /// No description provided for @serverDetailsTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get serverDetailsTagsLabel;

  /// No description provided for @serverDetailsTrustedHostTitle.
  ///
  /// In en, this message translates to:
  /// **'Trusted Host Fingerprint'**
  String get serverDetailsTrustedHostTitle;

  /// No description provided for @serverDetailsNoTrustedHost.
  ///
  /// In en, this message translates to:
  /// **'No fingerprint trusted yet. Test or connect to verify the host key.'**
  String get serverDetailsNoTrustedHost;

  /// No description provided for @serverDetailsRevokeTrustAction.
  ///
  /// In en, this message translates to:
  /// **'Revoke Trust'**
  String get serverDetailsRevokeTrustAction;

  /// No description provided for @serverDetailsRevokeTrustConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke trusted host key?'**
  String get serverDetailsRevokeTrustConfirmTitle;

  /// No description provided for @serverDetailsRevokeTrustConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The next connection will require verifying the server fingerprint again.'**
  String get serverDetailsRevokeTrustConfirmBody;

  /// No description provided for @serverDetailsProjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get serverDetailsProjectsTitle;

  /// No description provided for @serverDetailsProjectsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'No projects yet. Project management arrives in Stage 4.'**
  String get serverDetailsProjectsPlaceholder;

  /// No description provided for @serverDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete server?'**
  String get serverDeleteConfirmTitle;

  /// No description provided for @serverDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This removes \"{name}\" and any saved password for it. Shared SSH keys are kept.'**
  String serverDeleteConfirmBody(String name);

  /// No description provided for @groupsTagsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Groups & Tags'**
  String get groupsTagsSheetTitle;

  /// No description provided for @groupsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Server Groups'**
  String get groupsSectionTitle;

  /// No description provided for @tagsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Server Tags'**
  String get tagsSectionTitle;

  /// No description provided for @groupNameHint.
  ///
  /// In en, this message translates to:
  /// **'New group name'**
  String get groupNameHint;

  /// No description provided for @tagNameHint.
  ///
  /// In en, this message translates to:
  /// **'New tag name'**
  String get tagNameHint;

  /// No description provided for @groupDeleteConfirmNote.
  ///
  /// In en, this message translates to:
  /// **'Deleting a group keeps its servers ungrouped.'**
  String get groupDeleteConfirmNote;

  /// No description provided for @hostTrustFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify SSH Host Key'**
  String get hostTrustFirstTitle;

  /// No description provided for @hostTrustFirstBadge.
  ///
  /// In en, this message translates to:
  /// **'First connection'**
  String get hostTrustFirstBadge;

  /// No description provided for @hostTrustFirstDescription.
  ///
  /// In en, this message translates to:
  /// **'Verify this fingerprint with your server administrator before trusting it.'**
  String get hostTrustFirstDescription;

  /// No description provided for @hostTrustChangedTitle.
  ///
  /// In en, this message translates to:
  /// **'Host Fingerprint Changed!'**
  String get hostTrustChangedTitle;

  /// No description provided for @hostTrustChangedBadge.
  ///
  /// In en, this message translates to:
  /// **'Connection blocked'**
  String get hostTrustChangedBadge;

  /// No description provided for @hostTrustChangedDescription.
  ///
  /// In en, this message translates to:
  /// **'The server presented a different host key than the one previously trusted. This may indicate a man-in-the-middle attack or a rebuilt server.'**
  String get hostTrustChangedDescription;

  /// No description provided for @hostTrustEndpointLabel.
  ///
  /// In en, this message translates to:
  /// **'Host & key type'**
  String get hostTrustEndpointLabel;

  /// No description provided for @hostTrustFingerprintLabel.
  ///
  /// In en, this message translates to:
  /// **'SHA-256 fingerprint'**
  String get hostTrustFingerprintLabel;

  /// No description provided for @hostTrustPreviousFingerprintLabel.
  ///
  /// In en, this message translates to:
  /// **'Previously trusted fingerprint'**
  String get hostTrustPreviousFingerprintLabel;

  /// No description provided for @hostTrustNewFingerprintLabel.
  ///
  /// In en, this message translates to:
  /// **'New presented fingerprint'**
  String get hostTrustNewFingerprintLabel;

  /// No description provided for @hostTrustAcceptAction.
  ///
  /// In en, this message translates to:
  /// **'Trust & Continue'**
  String get hostTrustAcceptAction;

  /// No description provided for @hostTrustReplaceAction.
  ///
  /// In en, this message translates to:
  /// **'Replace Trust'**
  String get hostTrustReplaceAction;

  /// No description provided for @sshKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'SSH Key Library'**
  String get sshKeysTitle;

  /// No description provided for @sshKeysImportAction.
  ///
  /// In en, this message translates to:
  /// **'Import Key'**
  String get sshKeysImportAction;

  /// No description provided for @sshKeysEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No SSH keys imported'**
  String get sshKeysEmptyTitle;

  /// No description provided for @sshKeysEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Import a private key file to create a secure internal copy without modifying the original file.'**
  String get sshKeysEmptyDescription;

  /// No description provided for @sshKeysPassphraseSaved.
  ///
  /// In en, this message translates to:
  /// **'Passphrase saved'**
  String get sshKeysPassphraseSaved;

  /// No description provided for @sshKeysPassphrasePrompt.
  ///
  /// In en, this message translates to:
  /// **'Prompt on connect'**
  String get sshKeysPassphrasePrompt;

  /// No description provided for @sshKeysPassphraseNone.
  ///
  /// In en, this message translates to:
  /// **'No passphrase'**
  String get sshKeysPassphraseNone;

  /// No description provided for @sshKeysReplaceAction.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get sshKeysReplaceAction;

  /// No description provided for @sshKeysImportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Private Key'**
  String get sshKeysImportDialogTitle;

  /// No description provided for @sshKeysReplaceDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace Private Key'**
  String get sshKeysReplaceDialogTitle;

  /// No description provided for @sshKeysNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Key name'**
  String get sshKeysNameLabel;

  /// No description provided for @sshKeysPassphraseLabel.
  ///
  /// In en, this message translates to:
  /// **'Key passphrase'**
  String get sshKeysPassphraseLabel;

  /// No description provided for @sshKeysSavePassphraseLabel.
  ///
  /// In en, this message translates to:
  /// **'Save passphrase securely on this device'**
  String get sshKeysSavePassphraseLabel;

  /// No description provided for @sshKeysPassphrasePromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Key Passphrase'**
  String get sshKeysPassphrasePromptTitle;

  /// No description provided for @sshKeysPassphrasePromptDescription.
  ///
  /// In en, this message translates to:
  /// **'This private key is encrypted. Enter its passphrase to continue.'**
  String get sshKeysPassphrasePromptDescription;

  /// No description provided for @sshKeysInvalidKeyError.
  ///
  /// In en, this message translates to:
  /// **'Could not import key. Ensure it is a valid OpenSSH, RSA, or ECDSA private key.'**
  String get sshKeysInvalidKeyError;

  /// No description provided for @sshKeysDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete SSH key?'**
  String get sshKeysDeleteConfirmTitle;

  /// No description provided for @sshKeysDeleteUnusedBody.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\" and its encrypted key copy permanently?'**
  String sshKeysDeleteUnusedBody(String name);

  /// No description provided for @sshKeysDeleteInUseBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is currently referenced by:'**
  String sshKeysDeleteInUseBody(String name);

  /// No description provided for @sshKeysUsageServerLabel.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get sshKeysUsageServerLabel;

  /// No description provided for @sshKeysUsageProjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get sshKeysUsageProjectLabel;

  /// No description provided for @sshConfigImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import SSH Config'**
  String get sshConfigImportTitle;

  /// No description provided for @sshConfigPickFileAction.
  ///
  /// In en, this message translates to:
  /// **'Choose File'**
  String get sshConfigPickFileAction;

  /// No description provided for @sshConfigEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Select an OpenSSH config file'**
  String get sshConfigEmptyTitle;

  /// No description provided for @sshConfigEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Supported fields: Host, HostName, Port, User, and IdentityFile. Unsupported directives such as ProxyJump are reported explicitly.'**
  String get sshConfigEmptyDescription;

  /// No description provided for @sshConfigNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No importable host entries were found in this file.'**
  String get sshConfigNoEntries;

  /// No description provided for @sshConfigWarningsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import warnings'**
  String get sshConfigWarningsTitle;

  /// No description provided for @sshConfigProxyJumpWarning.
  ///
  /// In en, this message translates to:
  /// **'ProxyJump is not supported. SSH Manager requires direct device-to-server reachability.'**
  String get sshConfigProxyJumpWarning;

  /// No description provided for @sshConfigIncludeWarning.
  ///
  /// In en, this message translates to:
  /// **'Include directives are not expanded automatically on Android.'**
  String get sshConfigIncludeWarning;

  /// No description provided for @sshConfigWildcardWarning.
  ///
  /// In en, this message translates to:
  /// **'Wildcard Host entry skipped: {detail}'**
  String sshConfigWildcardWarning(String detail);

  /// No description provided for @sshConfigInvalidPortWarning.
  ///
  /// In en, this message translates to:
  /// **'Invalid Port value ignored: {detail}'**
  String sshConfigInvalidPortWarning(String detail);

  /// No description provided for @sshConfigUnsupportedDirectiveWarning.
  ///
  /// In en, this message translates to:
  /// **'Unsupported directive ignored: {directive}'**
  String sshConfigUnsupportedDirectiveWarning(String directive);

  /// No description provided for @sshConfigIdentityHintLabel.
  ///
  /// In en, this message translates to:
  /// **'IdentityFile'**
  String get sshConfigIdentityHintLabel;

  /// No description provided for @sshConfigImportKeyFileAction.
  ///
  /// In en, this message translates to:
  /// **'Import Key File'**
  String get sshConfigImportKeyFileAction;

  /// No description provided for @sshConfigKeyLinkedLabel.
  ///
  /// In en, this message translates to:
  /// **'Key linked'**
  String get sshConfigKeyLinkedLabel;

  /// No description provided for @sshConfigSaveSelectedAction.
  ///
  /// In en, this message translates to:
  /// **'Save Selected ({count})'**
  String sshConfigSaveSelectedAction(int count);

  /// No description provided for @sshConfigSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved {count} server(s).'**
  String sshConfigSavedMessage(int count);

  /// No description provided for @sshConfigValidationError.
  ///
  /// In en, this message translates to:
  /// **'Check selected entries: name, host, valid port, username, and SSH key are required.'**
  String get sshConfigValidationError;

  /// No description provided for @settingsTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Project Templates'**
  String get settingsTemplatesTitle;

  /// No description provided for @settingsTemplatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse built-in templates and manage reusable custom shortcut templates.'**
  String get settingsTemplatesSubtitle;

  /// No description provided for @settingsTemplatesAction.
  ///
  /// In en, this message translates to:
  /// **'Manage Templates'**
  String get settingsTemplatesAction;

  /// No description provided for @serverOpenProjectsAction.
  ///
  /// In en, this message translates to:
  /// **'Open Projects'**
  String get serverOpenProjectsAction;

  /// No description provided for @serverDetailsActionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Server details'**
  String get serverDetailsActionTooltip;

  /// No description provided for @projectsAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add Project'**
  String get projectsAddAction;

  /// No description provided for @projectsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search project name, path, or type'**
  String get projectsSearchHint;

  /// No description provided for @projectsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No projects on this server'**
  String get projectsEmptyTitle;

  /// No description provided for @projectsEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a project to store its remote path, template shortcuts, notes, and connection behavior.'**
  String get projectsEmptyDescription;

  /// No description provided for @projectsFilteredEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching projects'**
  String get projectsFilteredEmptyTitle;

  /// No description provided for @projectsFilteredEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Adjust your search or clear the query.'**
  String get projectsFilteredEmptyDescription;

  /// No description provided for @projectTypeLaravel.
  ///
  /// In en, this message translates to:
  /// **'Laravel'**
  String get projectTypeLaravel;

  /// No description provided for @projectTypeNode.
  ///
  /// In en, this message translates to:
  /// **'Node.js'**
  String get projectTypeNode;

  /// No description provided for @projectTypeFlutter.
  ///
  /// In en, this message translates to:
  /// **'Flutter'**
  String get projectTypeFlutter;

  /// No description provided for @projectTypeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get projectTypeCustom;

  /// No description provided for @connectionBehaviorManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get connectionBehaviorManual;

  /// No description provided for @connectionBehaviorAutoConnect.
  ///
  /// In en, this message translates to:
  /// **'Auto Connect'**
  String get connectionBehaviorAutoConnect;

  /// No description provided for @projectFormAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Project'**
  String get projectFormAddTitle;

  /// No description provided for @projectFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Project'**
  String get projectFormEditTitle;

  /// No description provided for @projectFieldTemplateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start from template (optional)'**
  String get projectFieldTemplateLabel;

  /// No description provided for @projectFieldTemplateNone.
  ///
  /// In en, this message translates to:
  /// **'Choose a template to apply shortcuts'**
  String get projectFieldTemplateNone;

  /// No description provided for @projectFieldNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Project name'**
  String get projectFieldNameLabel;

  /// No description provided for @projectFieldRemotePathLabel.
  ///
  /// In en, this message translates to:
  /// **'Remote path'**
  String get projectFieldRemotePathLabel;

  /// No description provided for @projectFieldTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Project type'**
  String get projectFieldTypeLabel;

  /// No description provided for @projectFieldKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'SSH key reference (optional)'**
  String get projectFieldKeyLabel;

  /// No description provided for @projectFieldKeyNone.
  ///
  /// In en, this message translates to:
  /// **'Use server authentication'**
  String get projectFieldKeyNone;

  /// No description provided for @projectFieldConnectionBehaviorLabel.
  ///
  /// In en, this message translates to:
  /// **'Connection behavior'**
  String get projectFieldConnectionBehaviorLabel;

  /// No description provided for @projectFieldNotifyLabel.
  ///
  /// In en, this message translates to:
  /// **'Background command notifications'**
  String get projectFieldNotifyLabel;

  /// No description provided for @projectFieldNotifySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notify when commands finish while app is in the background.'**
  String get projectFieldNotifySubtitle;

  /// No description provided for @projectErrorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a project name.'**
  String get projectErrorNameRequired;

  /// No description provided for @projectErrorNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Project name must be 100 characters or fewer.'**
  String get projectErrorNameTooLong;

  /// No description provided for @projectErrorRemotePathRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the remote project path.'**
  String get projectErrorRemotePathRequired;

  /// No description provided for @projectErrorRemotePathInvalid.
  ///
  /// In en, this message translates to:
  /// **'Remote path must be a single line without null characters.'**
  String get projectErrorRemotePathInvalid;

  /// No description provided for @projectErrorShortcutsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Every shortcut group needs a name, and every shortcut needs a name and single-line command.'**
  String get projectErrorShortcutsInvalid;

  /// No description provided for @shortcutsEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Shortcut Groups & Commands'**
  String get shortcutsEditorTitle;

  /// No description provided for @shortcutsEditorHint.
  ///
  /// In en, this message translates to:
  /// **'Selecting a shortcut inserts it into Command Input for review; it never auto-executes.'**
  String get shortcutsEditorHint;

  /// No description provided for @shortcutAddGroupAction.
  ///
  /// In en, this message translates to:
  /// **'Add Group'**
  String get shortcutAddGroupAction;

  /// No description provided for @shortcutAddItemAction.
  ///
  /// In en, this message translates to:
  /// **'Add Shortcut'**
  String get shortcutAddItemAction;

  /// No description provided for @shortcutGroupNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get shortcutGroupNameLabel;

  /// No description provided for @shortcutNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Shortcut name'**
  String get shortcutNameLabel;

  /// No description provided for @shortcutCommandLabel.
  ///
  /// In en, this message translates to:
  /// **'Single command'**
  String get shortcutCommandLabel;

  /// No description provided for @shortcutFavoriteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle favorite'**
  String get shortcutFavoriteTooltip;

  /// No description provided for @shortcutMoveUpTooltip.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get shortcutMoveUpTooltip;

  /// No description provided for @shortcutMoveDownTooltip.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get shortcutMoveDownTooltip;

  /// No description provided for @projectDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Project Details'**
  String get projectDetailsTitle;

  /// No description provided for @projectDetailsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Project not found.'**
  String get projectDetailsNotFound;

  /// No description provided for @projectDetailsTerminalTitle.
  ///
  /// In en, this message translates to:
  /// **'Interactive Terminal'**
  String get projectDetailsTerminalTitle;

  /// No description provided for @projectDetailsTerminalPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Live SSH PTY terminal and tabs arrive in Stages 5–6.'**
  String get projectDetailsTerminalPlaceholder;

  /// No description provided for @projectDetailsNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Project Notes'**
  String get projectDetailsNotesTitle;

  /// No description provided for @projectDetailsNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Plain-text notes saved separately from terminal output and history.'**
  String get projectDetailsNotesHint;

  /// No description provided for @projectDetailsSaveNotesAction.
  ///
  /// In en, this message translates to:
  /// **'Save Notes'**
  String get projectDetailsSaveNotesAction;

  /// No description provided for @projectDetailsNotesSaved.
  ///
  /// In en, this message translates to:
  /// **'Project notes saved.'**
  String get projectDetailsNotesSaved;

  /// No description provided for @projectDetailsDuplicateAction.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Project'**
  String get projectDetailsDuplicateAction;

  /// No description provided for @projectDetailsSaveTemplateAction.
  ///
  /// In en, this message translates to:
  /// **'Save as Template'**
  String get projectDetailsSaveTemplateAction;

  /// No description provided for @projectDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete project?'**
  String get projectDeleteConfirmTitle;

  /// No description provided for @projectDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This removes \"{name}\", its notes, and shortcuts. Its server will NOT be deleted.'**
  String projectDeleteConfirmBody(String name);

  /// No description provided for @projectDuplicateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Project'**
  String get projectDuplicateDialogTitle;

  /// No description provided for @projectDuplicateDialogNote.
  ///
  /// In en, this message translates to:
  /// **'Copies configuration, shortcuts, and a valid SSH key reference. Terminal sessions and command history are excluded.'**
  String get projectDuplicateDialogNote;

  /// No description provided for @projectDuplicateDestinationServerLabel.
  ///
  /// In en, this message translates to:
  /// **'Destination server'**
  String get projectDuplicateDestinationServerLabel;

  /// No description provided for @projectDuplicateAction.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get projectDuplicateAction;

  /// No description provided for @projectDuplicateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Project duplicated.'**
  String get projectDuplicateSuccess;

  /// No description provided for @templatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Project Templates'**
  String get templatesTitle;

  /// No description provided for @templatesBuiltInSection.
  ///
  /// In en, this message translates to:
  /// **'Built-in Templates'**
  String get templatesBuiltInSection;

  /// No description provided for @templatesCustomSection.
  ///
  /// In en, this message translates to:
  /// **'Custom Templates'**
  String get templatesCustomSection;

  /// No description provided for @templatesCustomEmpty.
  ///
  /// In en, this message translates to:
  /// **'No custom templates yet. Create one or save from an existing project.'**
  String get templatesCustomEmpty;

  /// No description provided for @templatesBuiltInBadge.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get templatesBuiltInBadge;

  /// No description provided for @templatesCustomBadge.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get templatesCustomBadge;

  /// No description provided for @templatesAddAction.
  ///
  /// In en, this message translates to:
  /// **'New Template'**
  String get templatesAddAction;

  /// No description provided for @templateFormAddTitle.
  ///
  /// In en, this message translates to:
  /// **'New Template'**
  String get templateFormAddTitle;

  /// No description provided for @templateFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Template'**
  String get templateFormEditTitle;

  /// No description provided for @templateFieldNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Template name'**
  String get templateFieldNameLabel;

  /// No description provided for @templateFieldDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get templateFieldDescriptionLabel;

  /// No description provided for @templateNoSecretsNote.
  ///
  /// In en, this message translates to:
  /// **'Templates contain only shortcut groups and commands — never credentials or secrets.'**
  String get templateNoSecretsNote;

  /// No description provided for @templateDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete template?'**
  String get templateDeleteConfirmTitle;

  /// No description provided for @templateDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Remove custom template \"{name}\" permanently?'**
  String templateDeleteConfirmBody(String name);

  /// No description provided for @templateSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Template saved.'**
  String get templateSavedMessage;

  /// No description provided for @terminalTitle.
  ///
  /// In en, this message translates to:
  /// **'Terminal'**
  String get terminalTitle;

  /// No description provided for @terminalOpenAction.
  ///
  /// In en, this message translates to:
  /// **'Open Terminal'**
  String get terminalOpenAction;

  /// No description provided for @terminalConnectAction.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get terminalConnectAction;

  /// No description provided for @terminalReconnectAction.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get terminalReconnectAction;

  /// No description provided for @terminalDisconnectAction.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get terminalDisconnectAction;

  /// No description provided for @terminalStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get terminalStatusRunning;

  /// No description provided for @terminalStatusSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get terminalStatusSucceeded;

  /// No description provided for @terminalStatusTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Timed Out'**
  String get terminalStatusTimedOut;

  /// No description provided for @terminalStatusConnectionLost.
  ///
  /// In en, this message translates to:
  /// **'Connection Lost'**
  String get terminalStatusConnectionLost;

  /// No description provided for @terminalInterruptedRunningCommand.
  ///
  /// In en, this message translates to:
  /// **'Connection lost while a command was running. The previous shell session ended and its process was not restored. Reconnect to start a new shell.'**
  String get terminalInterruptedRunningCommand;

  /// No description provided for @terminalConnectionLostMessage.
  ///
  /// In en, this message translates to:
  /// **'SSH connection dropped. Reconnect to start a new Login Shell.'**
  String get terminalConnectionLostMessage;

  /// No description provided for @terminalCommandInputHint.
  ///
  /// In en, this message translates to:
  /// **'Enter command (Shift+Enter for newline)'**
  String get terminalCommandInputHint;

  /// No description provided for @terminalSendCommandTooltip.
  ///
  /// In en, this message translates to:
  /// **'Run command'**
  String get terminalSendCommandTooltip;

  /// No description provided for @terminalFontDecreaseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Decrease terminal font size'**
  String get terminalFontDecreaseTooltip;

  /// No description provided for @terminalFontIncreaseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Increase terminal font size'**
  String get terminalFontIncreaseTooltip;

  /// No description provided for @terminalNewTabAction.
  ///
  /// In en, this message translates to:
  /// **'New Tab'**
  String get terminalNewTabAction;

  /// No description provided for @terminalNewTabDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'New Terminal Tab'**
  String get terminalNewTabDialogTitle;

  /// No description provided for @terminalNewTabPathLastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used path'**
  String get terminalNewTabPathLastUsed;

  /// No description provided for @terminalNewTabPathProject.
  ///
  /// In en, this message translates to:
  /// **'Project path'**
  String get terminalNewTabPathProject;

  /// No description provided for @terminalTabRenameAction.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get terminalTabRenameAction;

  /// No description provided for @terminalTabMoveLeftAction.
  ///
  /// In en, this message translates to:
  /// **'Move left'**
  String get terminalTabMoveLeftAction;

  /// No description provided for @terminalTabMoveRightAction.
  ///
  /// In en, this message translates to:
  /// **'Move right'**
  String get terminalTabMoveRightAction;

  /// No description provided for @terminalTabCloseAction.
  ///
  /// In en, this message translates to:
  /// **'Close tab'**
  String get terminalTabCloseAction;

  /// No description provided for @terminalTabRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Terminal Tab'**
  String get terminalTabRenameTitle;

  /// No description provided for @terminalTabNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Tab name'**
  String get terminalTabNameLabel;

  /// No description provided for @terminalCloseRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'Close running tab?'**
  String get terminalCloseRunningTitle;

  /// No description provided for @terminalCloseRunningBody.
  ///
  /// In en, this message translates to:
  /// **'A command appears to be running in \"{name}\". Closing this tab ends its SSH shell session.'**
  String terminalCloseRunningBody(String name);

  /// No description provided for @sessionLimitReachedTitle.
  ///
  /// In en, this message translates to:
  /// **'Session Limit Reached'**
  String get sessionLimitReachedTitle;

  /// No description provided for @sessionLimitReachedBody.
  ///
  /// In en, this message translates to:
  /// **'You already have {active} of {max} active SSH sessions open. Existing sessions are never disconnected automatically. Close a session first to open a new one.'**
  String sessionLimitReachedBody(int active, int max);

  /// No description provided for @sessionLimitOpenSessionsAction.
  ///
  /// In en, this message translates to:
  /// **'Open Sessions'**
  String get sessionLimitOpenSessionsAction;

  /// No description provided for @settingsSessionLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Sessions Limit'**
  String get settingsSessionLimitTitle;

  /// No description provided for @settingsSessionLimitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Maximum concurrent SSH sessions (1–15). Opening beyond this limit never auto-disconnects existing sessions.'**
  String get settingsSessionLimitSubtitle;

  /// No description provided for @backgroundLimitationNote.
  ///
  /// In en, this message translates to:
  /// **'Active sessions use an Android foreground service, but the OS or battery saver may still terminate background processes.'**
  String get backgroundLimitationNote;

  /// No description provided for @exitWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Active SSH Sessions'**
  String get exitWarningTitle;

  /// No description provided for @exitWarningBody.
  ///
  /// In en, this message translates to:
  /// **'Closing the app may terminate {count} active SSH session(s) and any running commands.'**
  String exitWarningBody(int count);

  /// No description provided for @exitWarningStayAction.
  ///
  /// In en, this message translates to:
  /// **'Stay in App'**
  String get exitWarningStayAction;

  /// No description provided for @exitWarningConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Close & Exit'**
  String get exitWarningConfirmAction;

  /// No description provided for @settingsGlobalShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Global Shortcuts'**
  String get settingsGlobalShortcutsTitle;

  /// No description provided for @settingsGlobalShortcutsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reusable single-command snippets shared across all projects.'**
  String get settingsGlobalShortcutsSubtitle;

  /// No description provided for @settingsGlobalShortcutsAction.
  ///
  /// In en, this message translates to:
  /// **'Manage Shortcuts'**
  String get settingsGlobalShortcutsAction;

  /// No description provided for @settingsHapticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get settingsHapticsTitle;

  /// No description provided for @settingsHapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtle feedback when selecting shortcuts, running commands, switching tabs, or connecting.'**
  String get settingsHapticsSubtitle;

  /// No description provided for @settingsHapticsToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable haptic feedback'**
  String get settingsHapticsToggleLabel;

  /// No description provided for @settingsRiskLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'Dangerous Command Protection'**
  String get settingsRiskLevelTitle;

  /// No description provided for @settingsRiskLevelSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Warn before running risky commands. Never silently blocks commands.'**
  String get settingsRiskLevelSubtitle;

  /// No description provided for @riskLevelOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get riskLevelOff;

  /// No description provided for @riskLevelHighOnly.
  ///
  /// In en, this message translates to:
  /// **'High only'**
  String get riskLevelHighOnly;

  /// No description provided for @riskLevelStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get riskLevelStandard;

  /// No description provided for @riskLevelStrict.
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get riskLevelStrict;

  /// No description provided for @shortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get shortcutsTitle;

  /// No description provided for @globalShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Global Shortcuts'**
  String get globalShortcutsTitle;

  /// No description provided for @shortcutsManageGlobalAction.
  ///
  /// In en, this message translates to:
  /// **'Manage Global'**
  String get shortcutsManageGlobalAction;

  /// No description provided for @shortcutsAddGroupAction.
  ///
  /// In en, this message translates to:
  /// **'New Group'**
  String get shortcutsAddGroupAction;

  /// No description provided for @shortcutsAddShortcutAction.
  ///
  /// In en, this message translates to:
  /// **'Add Shortcut'**
  String get shortcutsAddShortcutAction;

  /// No description provided for @shortcutsGroupNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get shortcutsGroupNameLabel;

  /// No description provided for @shortcutsNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Shortcut name'**
  String get shortcutsNameLabel;

  /// No description provided for @shortcutsCommandLabel.
  ///
  /// In en, this message translates to:
  /// **'Single command'**
  String get shortcutsCommandLabel;

  /// No description provided for @shortcutsCommandHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. cd {project_path} && ls -la'**
  String shortcutsCommandHint(Object project_path);

  /// No description provided for @shortcutsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No shortcuts yet'**
  String get shortcutsEmptyTitle;

  /// No description provided for @shortcutsEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a group to save reusable single-command snippets. Shortcuts only insert text — they never auto-execute.'**
  String get shortcutsEmptyDescription;

  /// No description provided for @shortcutsFavoritesSection.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get shortcutsFavoritesSection;

  /// No description provided for @shortcutsProjectSection.
  ///
  /// In en, this message translates to:
  /// **'Project Shortcuts'**
  String get shortcutsProjectSection;

  /// No description provided for @shortcutsGlobalSection.
  ///
  /// In en, this message translates to:
  /// **'Global Shortcuts'**
  String get shortcutsGlobalSection;

  /// No description provided for @shortcutsErrorCommandEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a command.'**
  String get shortcutsErrorCommandEmpty;

  /// No description provided for @shortcutsErrorCommandMultiline.
  ///
  /// In en, this message translates to:
  /// **'Each shortcut must be a single command (no newlines).'**
  String get shortcutsErrorCommandMultiline;

  /// No description provided for @shortcutsErrorGroupRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a group name.'**
  String get shortcutsErrorGroupRequired;

  /// No description provided for @shortcutsErrorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a shortcut name.'**
  String get shortcutsErrorNameRequired;

  /// No description provided for @shortcutsDeleteGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete shortcut group?'**
  String get shortcutsDeleteGroupTitle;

  /// No description provided for @shortcutsDeleteGroupBody.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\" and all shortcuts inside it?'**
  String shortcutsDeleteGroupBody(String name);

  /// No description provided for @shortcutsDeleteShortcutTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete shortcut?'**
  String get shortcutsDeleteShortcutTitle;

  /// No description provided for @shortcutsDeleteShortcutBody.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\" permanently?'**
  String shortcutsDeleteShortcutBody(String name);

  /// No description provided for @shortcutsCustomVarsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shortcut Variables'**
  String get shortcutsCustomVarsTitle;

  /// No description provided for @shortcutsCustomVarsDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter values to insert this command for review. It will not execute automatically.'**
  String get shortcutsCustomVarsDescription;

  /// No description provided for @shortcutsCustomVarRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a value without newlines.'**
  String get shortcutsCustomVarRequired;

  /// No description provided for @shortcutsInsertAction.
  ///
  /// In en, this message translates to:
  /// **'Insert'**
  String get shortcutsInsertAction;

  /// No description provided for @terminalShortcutsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get terminalShortcutsTooltip;

  /// No description provided for @terminalHistoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Command history'**
  String get terminalHistoryTooltip;

  /// No description provided for @terminalSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search output'**
  String get terminalSearchTooltip;

  /// No description provided for @terminalSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search current tab output...'**
  String get terminalSearchHint;

  /// No description provided for @terminalSearchPrevTooltip.
  ///
  /// In en, this message translates to:
  /// **'Previous match'**
  String get terminalSearchPrevTooltip;

  /// No description provided for @terminalSearchNextTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get terminalSearchNextTooltip;

  /// No description provided for @terminalCopyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get terminalCopyTooltip;

  /// No description provided for @terminalPasteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get terminalPasteTooltip;

  /// No description provided for @terminalCopiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard.'**
  String get terminalCopiedMessage;

  /// No description provided for @terminalHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Project Command History'**
  String get terminalHistoryTitle;

  /// No description provided for @terminalHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No commands recorded for this project yet.'**
  String get terminalHistoryEmpty;

  /// No description provided for @terminalHistoryClearAction.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get terminalHistoryClearAction;

  /// No description provided for @terminalHistoryClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear command history?'**
  String get terminalHistoryClearTitle;

  /// No description provided for @terminalHistoryClearBody.
  ///
  /// In en, this message translates to:
  /// **'Delete all saved command history for this project?'**
  String get terminalHistoryClearBody;

  /// No description provided for @terminalHistoryInsertHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a command to insert it for review. It never auto-executes.'**
  String get terminalHistoryInsertHint;

  /// No description provided for @commandRiskTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Risky Command'**
  String get commandRiskTitle;

  /// No description provided for @commandRiskHighTitle.
  ///
  /// In en, this message translates to:
  /// **'High-Risk Command Warning'**
  String get commandRiskHighTitle;

  /// No description provided for @commandRiskServerLabel.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get commandRiskServerLabel;

  /// No description provided for @commandRiskProjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get commandRiskProjectLabel;

  /// No description provided for @commandRiskPatternLabel.
  ///
  /// In en, this message translates to:
  /// **'Matched pattern'**
  String get commandRiskPatternLabel;

  /// No description provided for @commandRiskAckLabel.
  ///
  /// In en, this message translates to:
  /// **'I understand the risk on this server and project.'**
  String get commandRiskAckLabel;

  /// No description provided for @commandRiskRunAction.
  ///
  /// In en, this message translates to:
  /// **'Run Command'**
  String get commandRiskRunAction;

  /// No description provided for @terminalGlobalBadge.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get terminalGlobalBadge;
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
