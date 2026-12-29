import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/navigation/app_routes.dart';
import '../../../core/security/secret_reveal_policy.dart';
import '../../../core/storage/models/ssh_key_metadata.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../app_lock/presentation/app_lock_providers.dart';
import '../../app_lock/presentation/sensitive_screen_guard.dart';
import '../../ssh/domain/auth_method.dart';
import '../../ssh/domain/ssh_transport.dart';
import '../../ssh/presentation/host_trust_dialog.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../domain/server_management_service.dart';
import '../domain/server_validator.dart';
import 'servers_providers.dart';

/// Add / Edit Server screen (`docs/design/screens/servers.md §2`).
///
/// Testing a connection NEVER persists unsaved server fields or passwords.
class ServerFormScreen extends ConsumerStatefulWidget {
  const ServerFormScreen({super.key, this.serverId});

  final String? serverId;

  @override
  ConsumerState<ServerFormScreen> createState() => _ServerFormScreenState();
}

class _ServerFormScreenState extends ConsumerState<ServerFormScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _hostController = TextEditingController();
  final TextEditingController _portController = TextEditingController(
    text: '22',
  );
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  AuthMethod _authMethod = AuthMethod.password;
  String? _sshKeyId;
  String? _groupId;
  final Set<String> _selectedTagIds = <String>{};

  bool _isInitializing = false;
  bool _hasExistingSavedPassword = false;
  bool _isTesting = false;
  bool _isSaving = false;

  Set<ServerValidationErrorCode> _validationErrors =
      const <ServerValidationErrorCode>{};
  SshTestResult? _lastTestResult;

  late final SecretRevealController _passwordReveal;
  Timer? _revealAutoHideTimer;

  bool get _isEditing => widget.serverId != null;

  @override
  void initState() {
    super.initState();
    _passwordReveal = SecretRevealController(clock: ref.read(clockProvider));
    if (_isEditing) {
      _loadExistingServer();
    }
  }

  Future<void> _loadExistingServer() async {
    setState(() => _isInitializing = true);
    final service = ref.read(serverManagementServiceProvider);
    final server = await service.getServerById(widget.serverId!);
    final hasPassword = server == null
        ? false
        : await service.hasSavedPassword(server.id);
    if (!mounted) {
      return;
    }
    if (server != null) {
      _nameController.text = server.name;
      _hostController.text = server.host;
      _portController.text = server.port.toString();
      _usernameController.text = server.username;
      _authMethod = server.authMethod;
      _sshKeyId = server.sshKeyId;
      _groupId = server.groupId;
      _selectedTagIds
        ..clear()
        ..addAll(server.tagIds);
      _hasExistingSavedPassword = hasPassword;
    }
    setState(() => _isInitializing = false);
  }

  @override
  void dispose() {
    _revealAutoHideTimer?.cancel();
    _nameController.dispose();
    _hostController.dispose();
    _portController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  ServerDraft _buildDraft() {
    return ServerDraft(
      existingServerId: widget.serverId,
      name: _nameController.text,
      host: _hostController.text,
      port: int.tryParse(_portController.text.trim()),
      username: _usernameController.text,
      authMethod: _authMethod,
      password: _passwordController.text,
      hasExistingSavedPassword: _hasExistingSavedPassword,
      sshKeyId: _sshKeyId,
      groupId: _groupId,
      tagIds: _selectedTagIds.toList(growable: false),
    );
  }

  void _togglePasswordReveal() {
    _revealAutoHideTimer?.cancel();
    final revealed = _passwordReveal.toggle();
    setState(() {});
    if (revealed) {
      _revealAutoHideTimer = Timer(_passwordReveal.policy.revealDuration, () {
        if (mounted) {
          setState(() => _passwordReveal.hide());
        }
      });
    }
  }

  Future<void> _onTestConnection() async {
    final draft = _buildDraft();
    final validation = const ServerValidator().validate(draft);
    if (!validation.isValid) {
      setState(() {
        _validationErrors = validation.errors;
        _lastTestResult = null;
      });
      return;
    }

    setState(() {
      _validationErrors = const <ServerValidationErrorCode>{};
      _isTesting = true;
      _lastTestResult = null;
    });

    final controller = ref.read(serversControllerProvider.notifier);
    String? ephemeralPassphrase;
    var result = await controller.testDraftConnection(draft);

    if (mounted &&
        result.failureKind == SshTestFailureKind.passphraseRequired) {
      setState(() => _isTesting = false);
      ephemeralPassphrase = await _promptPassphrase(context);
      if (ephemeralPassphrase != null &&
          ephemeralPassphrase.isNotEmpty &&
          mounted) {
        setState(() => _isTesting = true);
        result = await controller.testDraftConnection(
          draft,
          ephemeralPassphrase: ephemeralPassphrase,
        );
      }
    }

    if (mounted && result.hostTrustDecision != null) {
      final decision = result.hostTrustDecision!;
      setState(() => _isTesting = false);
      final trusted = await showHostTrustDialog(
        context: context,
        decision: decision,
      );
      if (trusted && mounted) {
        setState(() => _isTesting = true);
        result = await controller.trustHostAndRetest(
          draft,
          decision,
          ephemeralPassphrase: ephemeralPassphrase,
        );
      }
    }

    if (!mounted) {
      return;
    }
    setState(() {
      _isTesting = false;
      _lastTestResult = result;
    });
  }

  Future<void> _onSave() async {
    final draft = _buildDraft();
    final validation = const ServerValidator().validate(draft);
    if (!validation.isValid) {
      setState(() => _validationErrors = validation.errors);
      return;
    }

    setState(() {
      _validationErrors = const <ServerValidationErrorCode>{};
      _isSaving = true;
    });

    try {
      await ref.read(serversControllerProvider.notifier).saveServer(draft);
      if (!mounted) {
        return;
      }
      context.pop();
    } on ServerValidationException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _validationErrors = error.errors;
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final catalog = ref.watch(serversControllerProvider).value;
    final keys =
        ref.watch(sshKeysControllerProvider).value ?? const <SshKeyMetadata>[];

    final content = Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? l10n.serverFormEditTitle : l10n.serverFormAddTitle,
        ),
      ),
      body: _isInitializing
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: spacing.screenHorizontal,
                vertical: spacing.md,
              ),
              children: <Widget>[
                AppSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      TextField(
                        key: const Key('server_name_field'),
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: l10n.serverFieldNameLabel,
                          errorText: _errorText(
                            l10n,
                            const <ServerValidationErrorCode>[
                              ServerValidationErrorCode.nameRequired,
                              ServerValidationErrorCode.nameTooLong,
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      LtrBoundary(
                        child: TextField(
                          key: const Key('server_host_field'),
                          controller: _hostController,
                          keyboardType: TextInputType.url,
                          decoration: InputDecoration(
                            labelText: l10n.serverFieldHostLabel,
                            errorText: _errorText(
                              l10n,
                              const <ServerValidationErrorCode>[
                                ServerValidationErrorCode.hostRequired,
                                ServerValidationErrorCode.hostInvalid,
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      LtrBoundary(
                        child: TextField(
                          key: const Key('server_port_field'),
                          controller: _portController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: l10n.serverFieldPortLabel,
                            errorText: _errorText(
                              l10n,
                              const <ServerValidationErrorCode>[
                                ServerValidationErrorCode.portInvalid,
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      LtrBoundary(
                        child: TextField(
                          key: const Key('server_username_field'),
                          controller: _usernameController,
                          decoration: InputDecoration(
                            labelText: l10n.serverFieldUsernameLabel,
                            errorText: _errorText(
                              l10n,
                              const <ServerValidationErrorCode>[
                                ServerValidationErrorCode.usernameRequired,
                                ServerValidationErrorCode.usernameInvalid,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing.md),
                AppSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.serverFieldAuthMethodLabel,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(color: colors.foreground),
                      ),
                      SizedBox(height: spacing.xs),
                      Wrap(
                        spacing: spacing.xs,
                        children: <Widget>[
                          ChoiceChip(
                            key: const Key('auth_method_password'),
                            label: Text(l10n.authMethodPassword),
                            selected: _authMethod == AuthMethod.password,
                            onSelected: (_) => setState(() {
                              _authMethod = AuthMethod.password;
                              _lastTestResult = null;
                            }),
                          ),
                          ChoiceChip(
                            key: const Key('auth_method_private_key'),
                            label: Text(l10n.authMethodPrivateKey),
                            selected: _authMethod == AuthMethod.privateKey,
                            onSelected: (_) => setState(() {
                              _authMethod = AuthMethod.privateKey;
                              _lastTestResult = null;
                            }),
                          ),
                        ],
                      ),
                      SizedBox(height: spacing.md),
                      if (_authMethod == AuthMethod.password) ...<Widget>[
                        TextField(
                          key: const Key('server_password_field'),
                          controller: _passwordController,
                          obscureText: !_passwordReveal.isRevealed,
                          decoration: InputDecoration(
                            labelText: l10n.serverFieldPasswordLabel,
                            helperText: _hasExistingSavedPassword
                                ? l10n.serverFieldPasswordSavedHint
                                : null,
                            errorText: _errorText(
                              l10n,
                              const <ServerValidationErrorCode>[
                                ServerValidationErrorCode.passwordRequired,
                              ],
                            ),
                            suffixIcon: IconButton(
                              key: const Key('server_password_reveal_button'),
                              tooltip: _passwordReveal.isRevealed
                                  ? l10n.secretHideTooltip
                                  : l10n.secretRevealTooltip,
                              icon: Icon(
                                _passwordReveal.isRevealed
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                              onPressed: _togglePasswordReveal,
                            ),
                          ),
                        ),
                      ] else ...<Widget>[
                        if (keys.isEmpty)
                          Text(
                            l10n.serverFieldNoKeysHint,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: colors.mutedForeground),
                          )
                        else
                          DropdownButtonFormField<String>(
                            key: const Key('server_ssh_key_dropdown'),
                            initialValue: keys.any((k) => k.id == _sshKeyId)
                                ? _sshKeyId
                                : null,
                            decoration: InputDecoration(
                              labelText: l10n.serverFieldKeyLabel,
                              errorText: _errorText(
                                l10n,
                                const <ServerValidationErrorCode>[
                                  ServerValidationErrorCode.sshKeyRequired,
                                ],
                              ),
                            ),
                            hint: Text(l10n.serverFieldKeyNoneOption),
                            items: <DropdownMenuItem<String>>[
                              for (final key in keys)
                                DropdownMenuItem<String>(
                                  value: key.id,
                                  child: Text(key.name),
                                ),
                            ],
                            onChanged: (value) =>
                                setState(() => _sshKeyId = value),
                          ),
                        SizedBox(height: spacing.xs),
                        AppButton(
                          label: l10n.settingsKeysAction,
                          variant: AppButtonVariant.ghost,
                          leadingIcon: Icons.vpn_key_outlined,
                          onPressed: () => context.push(AppRoutes.sshKeys),
                        ),
                      ],
                    ],
                  ),
                ),
                if (catalog != null &&
                    (catalog.groups.isNotEmpty ||
                        catalog.tags.isNotEmpty)) ...<Widget>[
                  SizedBox(height: spacing.md),
                  AppSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        if (catalog.groups.isNotEmpty) ...<Widget>[
                          DropdownButtonFormField<String?>(
                            key: const Key('server_group_dropdown'),
                            initialValue:
                                catalog.groups.any((g) => g.id == _groupId)
                                ? _groupId
                                : null,
                            decoration: InputDecoration(
                              labelText: l10n.serverFieldGroupLabel,
                            ),
                            items: <DropdownMenuItem<String?>>[
                              DropdownMenuItem<String?>(
                                value: null,
                                child: Text(l10n.serverFieldNoGroupOption),
                              ),
                              for (final group in catalog.groups)
                                DropdownMenuItem<String?>(
                                  value: group.id,
                                  child: Text(group.name),
                                ),
                            ],
                            onChanged: (value) =>
                                setState(() => _groupId = value),
                          ),
                          SizedBox(height: spacing.md),
                        ],
                        if (catalog.tags.isNotEmpty) ...<Widget>[
                          Text(
                            l10n.serverFieldTagsLabel,
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(color: colors.foreground),
                          ),
                          SizedBox(height: spacing.xs),
                          Wrap(
                            spacing: spacing.xs,
                            runSpacing: spacing.xs,
                            children: <Widget>[
                              for (final tag in catalog.tags)
                                FilterChip(
                                  label: Text('#${tag.name}'),
                                  selected: _selectedTagIds.contains(tag.id),
                                  onSelected: (selected) {
                                    setState(() {
                                      if (selected) {
                                        _selectedTagIds.add(tag.id);
                                      } else {
                                        _selectedTagIds.remove(tag.id);
                                      }
                                    });
                                  },
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                SizedBox(height: spacing.md),
                if (_isTesting)
                  AppSurfaceCard(
                    child: Row(
                      children: <Widget>[
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: spacing.sm),
                        Expanded(child: Text(l10n.serverTestingConnection)),
                      ],
                    ),
                  )
                else if (_lastTestResult != null)
                  _TestResultCard(result: _lastTestResult!),
                SizedBox(height: spacing.md),
                Text(
                  l10n.serverTestUnsavedNote,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colors.mutedForeground),
                ),
                SizedBox(height: spacing.sm),
                Wrap(
                  spacing: spacing.sm,
                  runSpacing: spacing.sm,
                  children: <Widget>[
                    AppButton(
                      key: const Key('server_test_connection_button'),
                      label: l10n.serverTestConnectionAction,
                      variant: AppButtonVariant.outlined,
                      leadingIcon: Icons.network_check_outlined,
                      isLoading: _isTesting,
                      onPressed: _isSaving ? null : _onTestConnection,
                    ),
                    AppButton(
                      key: const Key('server_save_button'),
                      label: l10n.actionSave,
                      variant: AppButtonVariant.primary,
                      leadingIcon: Icons.save_outlined,
                      isLoading: _isSaving,
                      onPressed: _isTesting ? null : _onSave,
                    ),
                  ],
                ),
              ],
            ),
    );

    return _passwordReveal.isRevealed
        ? SensitiveScreenGuard(child: content)
        : content;
  }

  String? _errorText(
    AppLocalizations l10n,
    List<ServerValidationErrorCode> codes,
  ) {
    for (final code in codes) {
      if (_validationErrors.contains(code)) {
        return switch (code) {
          ServerValidationErrorCode.nameRequired =>
            l10n.serverErrorNameRequired,
          ServerValidationErrorCode.nameTooLong => l10n.serverErrorNameTooLong,
          ServerValidationErrorCode.hostRequired =>
            l10n.serverErrorHostRequired,
          ServerValidationErrorCode.hostInvalid => l10n.serverErrorHostInvalid,
          ServerValidationErrorCode.portInvalid => l10n.serverErrorPortInvalid,
          ServerValidationErrorCode.usernameRequired =>
            l10n.serverErrorUsernameRequired,
          ServerValidationErrorCode.usernameInvalid =>
            l10n.serverErrorUsernameInvalid,
          ServerValidationErrorCode.passwordRequired =>
            l10n.serverErrorPasswordRequired,
          ServerValidationErrorCode.sshKeyRequired =>
            l10n.serverErrorSshKeyRequired,
        };
      }
    }
    return null;
  }

  Future<String?> _promptPassphrase(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.sshKeysPassphrasePromptTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(l10n.sshKeysPassphrasePromptDescription),
            SizedBox(height: context.spacing.sm),
            TextField(
              key: const Key('ephemeral_passphrase_field'),
              controller: controller,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.sshKeysPassphraseLabel,
              ),
            ),
          ],
        ),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          AppButton(
            label: l10n.actionSave,
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }
}

class _TestResultCard extends StatelessWidget {
  const _TestResultCard({required this.result});

  final SshTestResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;
    final colors = context.colors;

    if (result.isSuccess) {
      return AppSurfaceCard(
        key: const Key('server_test_result_card'),
        child: Row(
          children: <Widget>[
            AppStatusBadge(
              label: l10n.serverStatusConnected,
              tone: AppStatusTone.success,
              icon: Icons.check_circle_outline,
            ),
            SizedBox(width: spacing.sm),
            Expanded(
              child: Text(
                l10n.serverTestSucceeded,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: colors.foreground),
              ),
            ),
          ],
        ),
      );
    }

    final message = switch (result.failureKind) {
      SshTestFailureKind.authenticationFailed => l10n.serverTestFailedAuth,
      SshTestFailureKind.passphraseRequired => l10n.serverTestFailedPassphrase,
      SshTestFailureKind.invalidPrivateKey => l10n.serverTestFailedInvalidKey,
      SshTestFailureKind.connectionRefused => l10n.serverTestFailedRefused,
      SshTestFailureKind.hostUnreachable => l10n.serverTestFailedUnreachable,
      SshTestFailureKind.timeout => l10n.serverTestFailedTimeout,
      SshTestFailureKind.protocolError => l10n.serverTestFailedProtocol,
      SshTestFailureKind.hostUntrusted => l10n.serverTestFailedUntrusted,
      SshTestFailureKind.hostFingerprintChanged => l10n.serverTestFailedChanged,
      _ => l10n.serverTestFailedUnknown,
    };

    return AppSurfaceCard(
      key: const Key('server_test_result_card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppStatusBadge(
            label: l10n.serverTestFailedPrefix,
            tone:
                result.failureKind == SshTestFailureKind.hostFingerprintChanged
                ? AppStatusTone.destructive
                : AppStatusTone.warning,
            icon: Icons.warning_amber_outlined,
          ),
          SizedBox(height: spacing.xs),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colors.foreground),
          ),
        ],
      ),
    );
  }
}
