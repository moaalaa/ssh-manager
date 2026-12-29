import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/storage/models/ssh_key_metadata.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_empty_state.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../servers/presentation/servers_providers.dart';
import '../domain/ssh_key_library_service.dart';
import '../domain/ssh_key_usage.dart';
import 'ssh_keys_providers.dart';

/// Shared SSH Key Library screen (`docs/design/screens/servers.md §5`).
class SshKeyLibraryScreen extends ConsumerStatefulWidget {
  const SshKeyLibraryScreen({super.key});

  @override
  ConsumerState<SshKeyLibraryScreen> createState() =>
      _SshKeyLibraryScreenState();
}

class _SshKeyLibraryScreenState extends ConsumerState<SshKeyLibraryScreen> {
  String? _statusError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final asyncKeys = ref.watch(sshKeysControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.sshKeysTitle)),
      body: asyncKeys.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => AppEmptyState(
          icon: Icons.error_outline,
          title: l10n.sshKeysInvalidKeyError,
          description: error.toString(),
          action: AppButton(
            label: l10n.actionRetry,
            variant: AppButtonVariant.outlined,
            onPressed: () =>
                ref.read(sshKeysControllerProvider.notifier).refresh(),
          ),
        ),
        data: (keys) {
          return ListView(
            padding: EdgeInsetsDirectional.fromSTEB(
              spacing.screenHorizontal,
              spacing.md,
              spacing.screenHorizontal,
              spacing.xl + 56,
            ),
            children: <Widget>[
              if (_statusError != null) ...<Widget>[
                AppSurfaceCard(
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.error_outline, color: colors.destructive),
                      SizedBox(width: spacing.xs),
                      Expanded(
                        child: Text(
                          _statusError!,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: colors.destructive),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing.md),
              ],
              if (keys.isEmpty)
                AppEmptyState(
                  icon: Icons.vpn_key_outlined,
                  title: l10n.sshKeysEmptyTitle,
                  description: l10n.sshKeysEmptyDescription,
                  action: AppButton(
                    key: const Key('ssh_keys_empty_import_button'),
                    label: l10n.sshKeysImportAction,
                    leadingIcon: Icons.file_upload_outlined,
                    onPressed: () => _handleImport(context),
                  ),
                )
              else
                for (final key in keys) ...<Widget>[
                  _KeyCard(
                    metadata: key,
                    onReplace: () => _handleReplace(context, key),
                    onDelete: () => _handleDelete(context, key),
                  ),
                  SizedBox(height: spacing.sm),
                ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('ssh_keys_import_fab'),
        onPressed: () => _handleImport(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.sshKeysImportAction),
      ),
    );
  }

  Future<void> _handleImport(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _statusError = null);

    final picked = await ref
        .read(deviceFilePickerProvider)
        .pickFile(dialogTitle: l10n.sshKeysImportDialogTitle);
    if (picked == null || !context.mounted) {
      return;
    }

    final inspection = await ref
        .read(sshKeyLibraryServiceProvider)
        .inspectKeyBytes(picked.bytes);
    if (!context.mounted) {
      return;
    }

    final formResult = await _showKeyMetadataDialog(
      context: context,
      title: l10n.sshKeysImportDialogTitle,
      initialName: picked.name,
      needsPassphrase: inspection.isEncrypted || inspection.passphraseRequired,
    );
    if (formResult == null || !context.mounted) {
      return;
    }

    try {
      await ref
          .read(sshKeysControllerProvider.notifier)
          .importKey(
            name: formResult.name,
            keyBytes: picked.bytes,
            passphrase: formResult.passphrase,
            savePassphrase: formResult.savePassphrase,
          );
    } on SshKeyLibraryException catch (error) {
      if (!mounted) {
        return;
      }
      setState(
        () => _statusError =
            error.code == SshKeyLibraryErrorCode.passphraseRequired
            ? l10n.serverTestFailedPassphrase
            : l10n.sshKeysInvalidKeyError,
      );
    }
  }

  Future<void> _handleReplace(
    BuildContext context,
    SshKeyMetadata existing,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _statusError = null);

    final picked = await ref
        .read(deviceFilePickerProvider)
        .pickFile(dialogTitle: l10n.sshKeysReplaceDialogTitle);
    if (picked == null || !context.mounted) {
      return;
    }

    final inspection = await ref
        .read(sshKeyLibraryServiceProvider)
        .inspectKeyBytes(picked.bytes);
    if (!context.mounted) {
      return;
    }

    final formResult = await _showKeyMetadataDialog(
      context: context,
      title: l10n.sshKeysReplaceDialogTitle,
      initialName: existing.name,
      needsPassphrase: inspection.isEncrypted || inspection.passphraseRequired,
    );
    if (formResult == null || !context.mounted) {
      return;
    }

    try {
      await ref
          .read(sshKeysControllerProvider.notifier)
          .replaceKey(
            keyId: existing.id,
            newKeyBytes: picked.bytes,
            newName: formResult.name,
            passphrase: formResult.passphrase,
            savePassphrase: formResult.savePassphrase,
          );
      if (mounted) {
        await ref.read(serversControllerProvider.notifier).refresh();
      }
    } on SshKeyLibraryException catch (error) {
      if (!mounted) {
        return;
      }
      setState(
        () => _statusError =
            error.code == SshKeyLibraryErrorCode.passphraseRequired
            ? l10n.serverTestFailedPassphrase
            : l10n.sshKeysInvalidKeyError,
      );
    }
  }

  Future<void> _handleDelete(BuildContext context, SshKeyMetadata key) async {
    final l10n = AppLocalizations.of(context)!;
    final usages = await ref
        .read(sshKeysControllerProvider.notifier)
        .getUsages(key.id);
    if (!context.mounted) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.sshKeysDeleteConfirmTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (usages.isEmpty)
                Text(l10n.sshKeysDeleteUnusedBody(key.name))
              else ...<Widget>[
                Text(l10n.sshKeysDeleteInUseBody(key.name)),
                SizedBox(height: dialogContext.spacing.sm),
                for (final usage in usages)
                  Padding(
                    padding: EdgeInsets.only(bottom: dialogContext.spacing.xxs),
                    child: Text(
                      '• ${usage.kind == SshKeyUsageKind.server ? l10n.sshKeysUsageServerLabel : l10n.sshKeysUsageProjectLabel}: ${usage.name}',
                      style: Theme.of(dialogContext).textTheme.bodyMedium
                          ?.copyWith(color: dialogContext.colors.foreground),
                    ),
                  ),
              ],
            ],
          ),
        ),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            key: const Key('ssh_key_delete_confirm_button'),
            label: l10n.actionDelete,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    await ref.read(sshKeysControllerProvider.notifier).deleteKey(key.id);
    if (mounted) {
      await ref.read(serversControllerProvider.notifier).refresh();
    }
  }

  Future<_KeyDialogResult?> _showKeyMetadataDialog({
    required BuildContext context,
    required String title,
    required String initialName,
    required bool needsPassphrase,
  }) async {
    return showDialog<_KeyDialogResult>(
      context: context,
      builder: (_) => _KeyMetadataDialog(
        title: title,
        initialName: initialName,
        needsPassphrase: needsPassphrase,
      ),
    );
  }
}

class _KeyCard extends StatelessWidget {
  const _KeyCard({
    required this.metadata,
    required this.onReplace,
    required this.onDelete,
  });

  final SshKeyMetadata metadata;
  final VoidCallback onReplace;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;

    final passphraseLabel = !metadata.hasPassphrase
        ? l10n.sshKeysPassphraseNone
        : (metadata.passphraseSaved
              ? l10n.sshKeysPassphraseSaved
              : l10n.sshKeysPassphrasePrompt);

    return AppSurfaceCard(
      key: Key('ssh_key_card_${metadata.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  metadata.name,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              AppStatusBadge(
                label: metadata.keyType.value.toUpperCase(),
                tone: AppStatusTone.info,
              ),
            ],
          ),
          SizedBox(height: spacing.xs),
          LtrBoundary(
            child: SelectableText(
              metadata.fingerprint,
              style: textTheme.bodySmall?.copyWith(
                fontFamily: 'monospace',
                color: colors.mutedForeground,
              ),
            ),
          ),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              AppStatusBadge(
                label: passphraseLabel,
                tone: metadata.passphraseSaved
                    ? AppStatusTone.success
                    : AppStatusTone.neutral,
              ),
              AppButton(
                key: Key('ssh_key_replace_${metadata.id}'),
                label: l10n.sshKeysReplaceAction,
                variant: AppButtonVariant.outlined,
                onPressed: onReplace,
              ),
              AppButton(
                key: Key('ssh_key_delete_${metadata.id}'),
                label: l10n.actionDelete,
                variant: AppButtonVariant.ghost,
                onPressed: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KeyDialogResult {
  const _KeyDialogResult({
    required this.name,
    this.passphrase,
    required this.savePassphrase,
  });

  final String name;
  final String? passphrase;
  final bool savePassphrase;
}

class _KeyMetadataDialog extends StatefulWidget {
  const _KeyMetadataDialog({
    required this.title,
    required this.initialName,
    required this.needsPassphrase,
  });

  final String title;
  final String initialName;
  final bool needsPassphrase;

  @override
  State<_KeyMetadataDialog> createState() => _KeyMetadataDialogState();
}

class _KeyMetadataDialogState extends State<_KeyMetadataDialog> {
  late final TextEditingController _nameController;
  final TextEditingController _passphraseController = TextEditingController();
  bool _savePassphrase = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passphraseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;

    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TextField(
              key: const Key('ssh_key_dialog_name_field'),
              controller: _nameController,
              decoration: InputDecoration(labelText: l10n.sshKeysNameLabel),
            ),
            if (widget.needsPassphrase) ...<Widget>[
              SizedBox(height: spacing.md),
              TextField(
                key: const Key('ssh_key_dialog_passphrase_field'),
                controller: _passphraseController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: l10n.sshKeysPassphraseLabel,
                ),
              ),
              SizedBox(height: spacing.xs),
              CheckboxListTile(
                key: const Key('ssh_key_save_passphrase_checkbox'),
                contentPadding: EdgeInsets.zero,
                value: _savePassphrase,
                onChanged: (value) =>
                    setState(() => _savePassphrase = value ?? true),
                title: Text(l10n.sshKeysSavePassphraseLabel),
              ),
            ],
          ],
        ),
      ),
      actions: <Widget>[
        AppButton(
          label: l10n.actionCancel,
          variant: AppButtonVariant.ghost,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          key: const Key('ssh_key_dialog_save_button'),
          label: l10n.actionSave,
          onPressed: () {
            final name = _nameController.text.trim();
            if (name.isEmpty) {
              return;
            }
            Navigator.of(context).pop(
              _KeyDialogResult(
                name: name,
                passphrase: widget.needsPassphrase
                    ? _passphraseController.text
                    : null,
                savePassphrase: _savePassphrase,
              ),
            );
          },
        ),
      ],
    );
  }
}
