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

  @override
  String get appLockSetupTitle => 'Set Up App Lock';

  @override
  String get appLockSetupHeading => 'Protect your SSH manager';

  @override
  String get appLockSetupSubtitle =>
      'Create a 4–8 digit fallback PIN before using the app. Screenshots are blocked on this screen.';

  @override
  String get appLockUnlockTitle => 'App Locked';

  @override
  String get appLockUnlockHeading => 'Unlock SSH Manager';

  @override
  String get appLockUnlockSubtitle =>
      'Authenticate to access your servers and terminal settings.';

  @override
  String get appLockPinLabel => 'PIN';

  @override
  String get appLockPinHint => '4 to 8 digits';

  @override
  String get appLockConfirmPinLabel => 'Confirm PIN';

  @override
  String get secretRevealTooltip => 'Temporarily reveal value';

  @override
  String get secretHideTooltip => 'Hide value';

  @override
  String get appLockBiometricsToggleTitle => 'Enable biometric unlock';

  @override
  String get appLockBiometricsToggleSubtitle =>
      'Use fingerprint or face unlock alongside your PIN.';

  @override
  String get appLockTimeoutTitle => 'Auto-lock after inactivity';

  @override
  String get lockTimeoutImmediately => 'Immediately';

  @override
  String get lockTimeout30Seconds => '30 seconds';

  @override
  String get lockTimeout1Minute => '1 minute';

  @override
  String get lockTimeout5Minutes => '5 minutes';

  @override
  String get lockTimeout15Minutes => '15 minutes';

  @override
  String get appLockSetupSubmit => 'Enable App Lock';

  @override
  String get appLockUnlockAction => 'Unlock';

  @override
  String get appLockBiometricAction => 'Use Biometrics';

  @override
  String get appLockBiometricReason => 'Authenticate to unlock SSH Manager';

  @override
  String get appLockNowAction => 'Lock Now';

  @override
  String get appLockErrorInvalidPin => 'PIN must be 4 to 8 digits.';

  @override
  String get appLockErrorPinMismatch => 'PIN entries do not match.';

  @override
  String get appLockErrorIncorrectPin => 'Incorrect PIN. Please try again.';

  @override
  String appLockErrorLockedOut(int seconds) {
    return 'Too many failed attempts. Try again in $seconds seconds.';
  }

  @override
  String get appLockErrorBiometricFailed =>
      'Biometric authentication failed. Use your PIN instead.';

  @override
  String get appLockErrorBiometricUnavailable =>
      'Biometrics are unavailable on this device. Use your PIN instead.';

  @override
  String get settingsAppLockTitle => 'App Lock';

  @override
  String get settingsAppLockSubtitle =>
      'Control inactivity lock timeout and biometric unlock.';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionSave => 'Save';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionClose => 'Close';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionClearFilters => 'Clear filters';

  @override
  String get settingsKeysTitle => 'SSH Key Library';

  @override
  String get settingsKeysSubtitle =>
      'Import, replace, inspect usage, and securely delete private keys.';

  @override
  String get settingsKeysAction => 'Manage Keys';

  @override
  String get serversAddAction => 'Add Server';

  @override
  String get serversImportConfigAction => 'Import Config';

  @override
  String get serversManageGroupsTagsAction => 'Groups & Tags';

  @override
  String get serversSearchHint => 'Search name, host, user, or tag';

  @override
  String get serversEmptyTitleV2 => 'No servers yet';

  @override
  String get serversEmptyDescriptionV2 =>
      'Add a direct SSH server or import an OpenSSH config file to get started.';

  @override
  String get serversFilteredEmptyTitle => 'No matching servers';

  @override
  String get serversFilteredEmptyDescription =>
      'Adjust your search or clear active group and tag filters.';

  @override
  String get serverStatusDisconnected => 'Disconnected';

  @override
  String get serverStatusConnecting => 'Connecting';

  @override
  String get serverStatusConnected => 'Connected';

  @override
  String get serverStatusReconnecting => 'Reconnecting';

  @override
  String get serverStatusFailed => 'Failed';

  @override
  String projectCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count projects',
      one: '1 project',
      zero: '0 projects',
    );
    return '$_temp0';
  }

  @override
  String get serverFormAddTitle => 'Add Server';

  @override
  String get serverFormEditTitle => 'Edit Server';

  @override
  String get serverFieldNameLabel => 'Server name';

  @override
  String get serverFieldHostLabel => 'Host or IP address';

  @override
  String get serverFieldPortLabel => 'Port';

  @override
  String get serverFieldUsernameLabel => 'Username';

  @override
  String get serverFieldAuthMethodLabel => 'Authentication method';

  @override
  String get authMethodPassword => 'Password';

  @override
  String get authMethodPrivateKey => 'Private key';

  @override
  String get serverFieldPasswordLabel => 'SSH password';

  @override
  String get serverFieldPasswordSavedHint =>
      'A password is already saved. Leave blank to keep it.';

  @override
  String get serverFieldKeyLabel => 'SSH private key';

  @override
  String get serverFieldKeyNoneOption => 'Select a key from the library';

  @override
  String get serverFieldNoKeysHint => 'No SSH keys imported yet.';

  @override
  String get serverFieldGroupLabel => 'Group (optional)';

  @override
  String get serverFieldNoGroupOption => 'No group';

  @override
  String get serverFieldTagsLabel => 'Tags';

  @override
  String get serverFieldNoTagsHint => 'No tags created yet.';

  @override
  String get serverTestConnectionAction => 'Test Connection';

  @override
  String get serverTestingConnection => 'Testing direct SSH connection...';

  @override
  String get serverTestSucceeded => 'Connection and authentication succeeded.';

  @override
  String get serverTestFailedPrefix => 'Connection test failed';

  @override
  String get serverTestFailedAuth =>
      'Authentication was rejected by the server.';

  @override
  String get serverTestFailedPassphrase =>
      'A passphrase is required to unlock the selected key.';

  @override
  String get serverTestFailedInvalidKey =>
      'The selected private key could not be read.';

  @override
  String get serverTestFailedRefused => 'Connection was refused by the server.';

  @override
  String get serverTestFailedUnreachable =>
      'Host could not be reached from this device.';

  @override
  String get serverTestFailedTimeout => 'Connection timed out.';

  @override
  String get serverTestFailedProtocol => 'SSH protocol error occurred.';

  @override
  String get serverTestFailedUntrusted =>
      'Connection cancelled because the host key was not trusted.';

  @override
  String get serverTestFailedChanged =>
      'Connection blocked because the host fingerprint changed.';

  @override
  String get serverTestFailedUnknown =>
      'Unable to complete the connection test.';

  @override
  String get serverTestUnsavedNote =>
      'Testing never saves unsaved server details.';

  @override
  String get serverErrorNameRequired => 'Enter a server name.';

  @override
  String get serverErrorNameTooLong =>
      'Server name must be 100 characters or fewer.';

  @override
  String get serverErrorHostRequired => 'Enter a host or IP address.';

  @override
  String get serverErrorHostInvalid =>
      'Host cannot contain spaces or control characters.';

  @override
  String get serverErrorPortInvalid => 'Enter a port between 1 and 65535.';

  @override
  String get serverErrorUsernameRequired => 'Enter a username.';

  @override
  String get serverErrorUsernameInvalid =>
      'Username cannot contain spaces or control characters.';

  @override
  String get serverErrorPasswordRequired => 'Enter an SSH password.';

  @override
  String get serverErrorSshKeyRequired => 'Select an SSH private key.';

  @override
  String get serverDetailsTitle => 'Server Details';

  @override
  String get serverDetailsNotFound => 'Server not found.';

  @override
  String get serverDetailsEndpointLabel => 'Endpoint';

  @override
  String get serverDetailsAuthLabel => 'Authentication';

  @override
  String get serverDetailsGroupLabel => 'Group';

  @override
  String get serverDetailsTagsLabel => 'Tags';

  @override
  String get serverDetailsTrustedHostTitle => 'Trusted Host Fingerprint';

  @override
  String get serverDetailsNoTrustedHost =>
      'No fingerprint trusted yet. Test or connect to verify the host key.';

  @override
  String get serverDetailsRevokeTrustAction => 'Revoke Trust';

  @override
  String get serverDetailsRevokeTrustConfirmTitle => 'Revoke trusted host key?';

  @override
  String get serverDetailsRevokeTrustConfirmBody =>
      'The next connection will require verifying the server fingerprint again.';

  @override
  String get serverDetailsProjectsTitle => 'Projects';

  @override
  String get serverDetailsProjectsPlaceholder =>
      'No projects yet. Project management arrives in Stage 4.';

  @override
  String get serverDeleteConfirmTitle => 'Delete server?';

  @override
  String serverDeleteConfirmBody(String name) {
    return 'This removes \"$name\" and any saved password for it. Shared SSH keys are kept.';
  }

  @override
  String get groupsTagsSheetTitle => 'Manage Groups & Tags';

  @override
  String get groupsSectionTitle => 'Server Groups';

  @override
  String get tagsSectionTitle => 'Server Tags';

  @override
  String get groupNameHint => 'New group name';

  @override
  String get tagNameHint => 'New tag name';

  @override
  String get groupDeleteConfirmNote =>
      'Deleting a group keeps its servers ungrouped.';

  @override
  String get hostTrustFirstTitle => 'Verify SSH Host Key';

  @override
  String get hostTrustFirstBadge => 'First connection';

  @override
  String get hostTrustFirstDescription =>
      'Verify this fingerprint with your server administrator before trusting it.';

  @override
  String get hostTrustChangedTitle => 'Host Fingerprint Changed!';

  @override
  String get hostTrustChangedBadge => 'Connection blocked';

  @override
  String get hostTrustChangedDescription =>
      'The server presented a different host key than the one previously trusted. This may indicate a man-in-the-middle attack or a rebuilt server.';

  @override
  String get hostTrustEndpointLabel => 'Host & key type';

  @override
  String get hostTrustFingerprintLabel => 'SHA-256 fingerprint';

  @override
  String get hostTrustPreviousFingerprintLabel =>
      'Previously trusted fingerprint';

  @override
  String get hostTrustNewFingerprintLabel => 'New presented fingerprint';

  @override
  String get hostTrustAcceptAction => 'Trust & Continue';

  @override
  String get hostTrustReplaceAction => 'Replace Trust';

  @override
  String get sshKeysTitle => 'SSH Key Library';

  @override
  String get sshKeysImportAction => 'Import Key';

  @override
  String get sshKeysEmptyTitle => 'No SSH keys imported';

  @override
  String get sshKeysEmptyDescription =>
      'Import a private key file to create a secure internal copy without modifying the original file.';

  @override
  String get sshKeysPassphraseSaved => 'Passphrase saved';

  @override
  String get sshKeysPassphrasePrompt => 'Prompt on connect';

  @override
  String get sshKeysPassphraseNone => 'No passphrase';

  @override
  String get sshKeysReplaceAction => 'Replace';

  @override
  String get sshKeysImportDialogTitle => 'Import Private Key';

  @override
  String get sshKeysReplaceDialogTitle => 'Replace Private Key';

  @override
  String get sshKeysNameLabel => 'Key name';

  @override
  String get sshKeysPassphraseLabel => 'Key passphrase';

  @override
  String get sshKeysSavePassphraseLabel =>
      'Save passphrase securely on this device';

  @override
  String get sshKeysPassphrasePromptTitle => 'Enter Key Passphrase';

  @override
  String get sshKeysPassphrasePromptDescription =>
      'This private key is encrypted. Enter its passphrase to continue.';

  @override
  String get sshKeysInvalidKeyError =>
      'Could not import key. Ensure it is a valid OpenSSH, RSA, or ECDSA private key.';

  @override
  String get sshKeysDeleteConfirmTitle => 'Delete SSH key?';

  @override
  String sshKeysDeleteUnusedBody(String name) {
    return 'Remove \"$name\" and its encrypted key copy permanently?';
  }

  @override
  String sshKeysDeleteInUseBody(String name) {
    return '\"$name\" is currently referenced by:';
  }

  @override
  String get sshKeysUsageServerLabel => 'Server';

  @override
  String get sshKeysUsageProjectLabel => 'Project';

  @override
  String get sshConfigImportTitle => 'Import SSH Config';

  @override
  String get sshConfigPickFileAction => 'Choose File';

  @override
  String get sshConfigEmptyTitle => 'Select an OpenSSH config file';

  @override
  String get sshConfigEmptyDescription =>
      'Supported fields: Host, HostName, Port, User, and IdentityFile. Unsupported directives such as ProxyJump are reported explicitly.';

  @override
  String get sshConfigNoEntries =>
      'No importable host entries were found in this file.';

  @override
  String get sshConfigWarningsTitle => 'Import warnings';

  @override
  String get sshConfigProxyJumpWarning =>
      'ProxyJump is not supported. SSH Manager requires direct device-to-server reachability.';

  @override
  String get sshConfigIncludeWarning =>
      'Include directives are not expanded automatically on Android.';

  @override
  String sshConfigWildcardWarning(String detail) {
    return 'Wildcard Host entry skipped: $detail';
  }

  @override
  String sshConfigInvalidPortWarning(String detail) {
    return 'Invalid Port value ignored: $detail';
  }

  @override
  String sshConfigUnsupportedDirectiveWarning(String directive) {
    return 'Unsupported directive ignored: $directive';
  }

  @override
  String get sshConfigIdentityHintLabel => 'IdentityFile';

  @override
  String get sshConfigImportKeyFileAction => 'Import Key File';

  @override
  String get sshConfigKeyLinkedLabel => 'Key linked';

  @override
  String sshConfigSaveSelectedAction(int count) {
    return 'Save Selected ($count)';
  }

  @override
  String sshConfigSavedMessage(int count) {
    return 'Saved $count server(s).';
  }

  @override
  String get sshConfigValidationError =>
      'Check selected entries: name, host, valid port, username, and SSH key are required.';
}
