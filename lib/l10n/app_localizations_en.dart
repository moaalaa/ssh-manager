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

  @override
  String get settingsTemplatesTitle => 'Project Templates';

  @override
  String get settingsTemplatesSubtitle =>
      'Browse built-in templates and manage reusable custom shortcut templates.';

  @override
  String get settingsTemplatesAction => 'Manage Templates';

  @override
  String get serverOpenProjectsAction => 'Open Projects';

  @override
  String get serverDetailsActionTooltip => 'Server details';

  @override
  String get projectsAddAction => 'Add Project';

  @override
  String get projectsSearchHint => 'Search project name, path, or type';

  @override
  String get projectsEmptyTitle => 'No projects on this server';

  @override
  String get projectsEmptyDescription =>
      'Create a project to store its remote path, template shortcuts, notes, and connection behavior.';

  @override
  String get projectsFilteredEmptyTitle => 'No matching projects';

  @override
  String get projectsFilteredEmptyDescription =>
      'Adjust your search or clear the query.';

  @override
  String get projectTypeLaravel => 'Laravel';

  @override
  String get projectTypeNode => 'Node.js';

  @override
  String get projectTypeFlutter => 'Flutter';

  @override
  String get projectTypeCustom => 'Custom';

  @override
  String get connectionBehaviorManual => 'Manual';

  @override
  String get connectionBehaviorAutoConnect => 'Auto Connect';

  @override
  String get projectFormAddTitle => 'Add Project';

  @override
  String get projectFormEditTitle => 'Edit Project';

  @override
  String get projectFieldTemplateLabel => 'Start from template (optional)';

  @override
  String get projectFieldTemplateNone => 'Choose a template to apply shortcuts';

  @override
  String get projectFieldNameLabel => 'Project name';

  @override
  String get projectFieldRemotePathLabel => 'Remote path';

  @override
  String get projectFieldTypeLabel => 'Project type';

  @override
  String get projectFieldKeyLabel => 'SSH key reference (optional)';

  @override
  String get projectFieldKeyNone => 'Use server authentication';

  @override
  String get projectFieldConnectionBehaviorLabel => 'Connection behavior';

  @override
  String get projectFieldNotifyLabel => 'Background command notifications';

  @override
  String get projectFieldNotifySubtitle =>
      'Notify when commands finish while app is in the background.';

  @override
  String get projectErrorNameRequired => 'Enter a project name.';

  @override
  String get projectErrorNameTooLong =>
      'Project name must be 100 characters or fewer.';

  @override
  String get projectErrorRemotePathRequired => 'Enter the remote project path.';

  @override
  String get projectErrorRemotePathInvalid =>
      'Remote path must be a single line without null characters.';

  @override
  String get projectErrorShortcutsInvalid =>
      'Every shortcut group needs a name, and every shortcut needs a name and single-line command.';

  @override
  String get shortcutsEditorTitle => 'Shortcut Groups & Commands';

  @override
  String get shortcutsEditorHint =>
      'Selecting a shortcut inserts it into Command Input for review; it never auto-executes.';

  @override
  String get shortcutAddGroupAction => 'Add Group';

  @override
  String get shortcutAddItemAction => 'Add Shortcut';

  @override
  String get shortcutGroupNameLabel => 'Group name';

  @override
  String get shortcutNameLabel => 'Shortcut name';

  @override
  String get shortcutCommandLabel => 'Single command';

  @override
  String get shortcutFavoriteTooltip => 'Toggle favorite';

  @override
  String get shortcutMoveUpTooltip => 'Move up';

  @override
  String get shortcutMoveDownTooltip => 'Move down';

  @override
  String get projectDetailsTitle => 'Project Details';

  @override
  String get projectDetailsNotFound => 'Project not found.';

  @override
  String get projectDetailsTerminalTitle => 'Interactive Terminal';

  @override
  String get projectDetailsTerminalPlaceholder =>
      'Live SSH PTY terminal and tabs arrive in Stages 5–6.';

  @override
  String get projectDetailsNotesTitle => 'Project Notes';

  @override
  String get projectDetailsNotesHint =>
      'Plain-text notes saved separately from terminal output and history.';

  @override
  String get projectDetailsSaveNotesAction => 'Save Notes';

  @override
  String get projectDetailsNotesSaved => 'Project notes saved.';

  @override
  String get projectDetailsDuplicateAction => 'Duplicate Project';

  @override
  String get projectDetailsSaveTemplateAction => 'Save as Template';

  @override
  String get projectDeleteConfirmTitle => 'Delete project?';

  @override
  String projectDeleteConfirmBody(String name) {
    return 'This removes \"$name\", its notes, and shortcuts. Its server will NOT be deleted.';
  }

  @override
  String get projectDuplicateDialogTitle => 'Duplicate Project';

  @override
  String get projectDuplicateDialogNote =>
      'Copies configuration, shortcuts, and a valid SSH key reference. Terminal sessions and command history are excluded.';

  @override
  String get projectDuplicateDestinationServerLabel => 'Destination server';

  @override
  String get projectDuplicateAction => 'Duplicate';

  @override
  String get projectDuplicateSuccess => 'Project duplicated.';

  @override
  String get templatesTitle => 'Project Templates';

  @override
  String get templatesBuiltInSection => 'Built-in Templates';

  @override
  String get templatesCustomSection => 'Custom Templates';

  @override
  String get templatesCustomEmpty =>
      'No custom templates yet. Create one or save from an existing project.';

  @override
  String get templatesBuiltInBadge => 'Built-in';

  @override
  String get templatesCustomBadge => 'Custom';

  @override
  String get templatesAddAction => 'New Template';

  @override
  String get templateFormAddTitle => 'New Template';

  @override
  String get templateFormEditTitle => 'Edit Template';

  @override
  String get templateFieldNameLabel => 'Template name';

  @override
  String get templateFieldDescriptionLabel => 'Description (optional)';

  @override
  String get templateNoSecretsNote =>
      'Templates contain only shortcut groups and commands — never credentials or secrets.';

  @override
  String get templateDeleteConfirmTitle => 'Delete template?';

  @override
  String templateDeleteConfirmBody(String name) {
    return 'Remove custom template \"$name\" permanently?';
  }

  @override
  String get templateSavedMessage => 'Template saved.';

  @override
  String get terminalTitle => 'Terminal';

  @override
  String get terminalOpenAction => 'Open Terminal';

  @override
  String get terminalConnectAction => 'Connect';

  @override
  String get terminalReconnectAction => 'Reconnect';

  @override
  String get terminalDisconnectAction => 'Disconnect';

  @override
  String get terminalStatusRunning => 'Running';

  @override
  String get terminalStatusSucceeded => 'Completed';

  @override
  String get terminalStatusTimedOut => 'Timed Out';

  @override
  String get terminalStatusConnectionLost => 'Connection Lost';

  @override
  String get terminalInterruptedRunningCommand =>
      'Connection lost while a command was running. The previous shell session ended and its process was not restored. Reconnect to start a new shell.';

  @override
  String get terminalConnectionLostMessage =>
      'SSH connection dropped. Reconnect to start a new Login Shell.';

  @override
  String get terminalCommandInputHint =>
      'Enter command (Shift+Enter for newline)';

  @override
  String get terminalSendCommandTooltip => 'Run command';

  @override
  String get terminalFontDecreaseTooltip => 'Decrease terminal font size';

  @override
  String get terminalFontIncreaseTooltip => 'Increase terminal font size';

  @override
  String get terminalNewTabAction => 'New Tab';

  @override
  String get terminalNewTabDialogTitle => 'New Terminal Tab';

  @override
  String get terminalNewTabPathLastUsed => 'Last used path';

  @override
  String get terminalNewTabPathProject => 'Project path';

  @override
  String get terminalTabRenameAction => 'Rename';

  @override
  String get terminalTabMoveLeftAction => 'Move left';

  @override
  String get terminalTabMoveRightAction => 'Move right';

  @override
  String get terminalTabCloseAction => 'Close tab';

  @override
  String get terminalTabRenameTitle => 'Rename Terminal Tab';

  @override
  String get terminalTabNameLabel => 'Tab name';

  @override
  String get terminalCloseRunningTitle => 'Close running tab?';

  @override
  String terminalCloseRunningBody(String name) {
    return 'A command appears to be running in \"$name\". Closing this tab ends its SSH shell session.';
  }

  @override
  String get sessionLimitReachedTitle => 'Session Limit Reached';

  @override
  String sessionLimitReachedBody(int active, int max) {
    return 'You already have $active of $max active SSH sessions open. Existing sessions are never disconnected automatically. Close a session first to open a new one.';
  }

  @override
  String get sessionLimitOpenSessionsAction => 'Open Sessions';

  @override
  String get settingsSessionLimitTitle => 'Active Sessions Limit';

  @override
  String get settingsSessionLimitSubtitle =>
      'Maximum concurrent SSH sessions (1–15). Opening beyond this limit never auto-disconnects existing sessions.';

  @override
  String get backgroundLimitationNote =>
      'Active sessions use an Android foreground service, but the OS or battery saver may still terminate background processes.';

  @override
  String get exitWarningTitle => 'Active SSH Sessions';

  @override
  String exitWarningBody(int count) {
    return 'Closing the app may terminate $count active SSH session(s) and any running commands.';
  }

  @override
  String get exitWarningStayAction => 'Stay in App';

  @override
  String get exitWarningConfirmAction => 'Close & Exit';

  @override
  String get settingsGlobalShortcutsTitle => 'Global Shortcuts';

  @override
  String get settingsGlobalShortcutsSubtitle =>
      'Reusable single-command snippets shared across all projects.';

  @override
  String get settingsGlobalShortcutsAction => 'Manage Shortcuts';

  @override
  String get settingsHapticsTitle => 'Haptic Feedback';

  @override
  String get settingsHapticsSubtitle =>
      'Subtle feedback when selecting shortcuts, running commands, switching tabs, or connecting.';

  @override
  String get settingsHapticsToggleLabel => 'Enable haptic feedback';

  @override
  String get settingsRiskLevelTitle => 'Dangerous Command Protection';

  @override
  String get settingsRiskLevelSubtitle =>
      'Warn before running risky commands. Never silently blocks commands.';

  @override
  String get riskLevelOff => 'Off';

  @override
  String get riskLevelHighOnly => 'High only';

  @override
  String get riskLevelStandard => 'Standard';

  @override
  String get riskLevelStrict => 'Strict';

  @override
  String get shortcutsTitle => 'Shortcuts';

  @override
  String get globalShortcutsTitle => 'Global Shortcuts';

  @override
  String get shortcutsManageGlobalAction => 'Manage Global';

  @override
  String get shortcutsAddGroupAction => 'New Group';

  @override
  String get shortcutsAddShortcutAction => 'Add Shortcut';

  @override
  String get shortcutsGroupNameLabel => 'Group name';

  @override
  String get shortcutsNameLabel => 'Shortcut name';

  @override
  String get shortcutsCommandLabel => 'Single command';

  @override
  String shortcutsCommandHint(Object project_path) {
    return 'e.g. cd $project_path && ls -la';
  }

  @override
  String get shortcutsEmptyTitle => 'No shortcuts yet';

  @override
  String get shortcutsEmptyDescription =>
      'Create a group to save reusable single-command snippets. Shortcuts only insert text — they never auto-execute.';

  @override
  String get shortcutsFavoritesSection => 'Favorites';

  @override
  String get shortcutsProjectSection => 'Project Shortcuts';

  @override
  String get shortcutsGlobalSection => 'Global Shortcuts';

  @override
  String get shortcutsErrorCommandEmpty => 'Enter a command.';

  @override
  String get shortcutsErrorCommandMultiline =>
      'Each shortcut must be a single command (no newlines).';

  @override
  String get shortcutsErrorGroupRequired => 'Enter a group name.';

  @override
  String get shortcutsErrorNameRequired => 'Enter a shortcut name.';

  @override
  String get shortcutsDeleteGroupTitle => 'Delete shortcut group?';

  @override
  String shortcutsDeleteGroupBody(String name) {
    return 'Remove \"$name\" and all shortcuts inside it?';
  }

  @override
  String get shortcutsDeleteShortcutTitle => 'Delete shortcut?';

  @override
  String shortcutsDeleteShortcutBody(String name) {
    return 'Remove \"$name\" permanently?';
  }

  @override
  String get shortcutsCustomVarsTitle => 'Shortcut Variables';

  @override
  String get shortcutsCustomVarsDescription =>
      'Enter values to insert this command for review. It will not execute automatically.';

  @override
  String get shortcutsCustomVarRequired => 'Enter a value without newlines.';

  @override
  String get shortcutsInsertAction => 'Insert';

  @override
  String get terminalShortcutsTooltip => 'Shortcuts';

  @override
  String get terminalHistoryTooltip => 'Command history';

  @override
  String get terminalSearchTooltip => 'Search output';

  @override
  String get terminalSearchHint => 'Search current tab output...';

  @override
  String get terminalSearchPrevTooltip => 'Previous match';

  @override
  String get terminalSearchNextTooltip => 'Next match';

  @override
  String get terminalCopyTooltip => 'Copy';

  @override
  String get terminalPasteTooltip => 'Paste';

  @override
  String get terminalCopiedMessage => 'Copied to clipboard.';

  @override
  String get terminalHistoryTitle => 'Project Command History';

  @override
  String get terminalHistoryEmpty =>
      'No commands recorded for this project yet.';

  @override
  String get terminalHistoryClearAction => 'Clear History';

  @override
  String get terminalHistoryClearTitle => 'Clear command history?';

  @override
  String get terminalHistoryClearBody =>
      'Delete all saved command history for this project?';

  @override
  String get terminalHistoryInsertHint =>
      'Tap a command to insert it for review. It never auto-executes.';

  @override
  String get commandRiskTitle => 'Confirm Risky Command';

  @override
  String get commandRiskHighTitle => 'High-Risk Command Warning';

  @override
  String get commandRiskServerLabel => 'Server';

  @override
  String get commandRiskProjectLabel => 'Project';

  @override
  String get commandRiskPatternLabel => 'Matched pattern';

  @override
  String get commandRiskAckLabel =>
      'I understand the risk on this server and project.';

  @override
  String get commandRiskRunAction => 'Run Command';

  @override
  String get terminalGlobalBadge => 'Global';
}
