import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_empty_state.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../ssh/domain/ssh_config_parser.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../domain/server_management_service.dart';
import '../domain/ssh_config_import_service.dart';
import 'servers_providers.dart';

/// OpenSSH `~/.ssh/config` import review screen
/// (`docs/design/screens/servers.md §6`).
class SshConfigImportScreen extends ConsumerStatefulWidget {
  const SshConfigImportScreen({super.key});

  @override
  ConsumerState<SshConfigImportScreen> createState() =>
      _SshConfigImportScreenState();
}

class _SshConfigImportScreenState extends ConsumerState<SshConfigImportScreen> {
  List<ImportableServerDraft>? _drafts;
  List<SshConfigWarning> _globalWarnings = const <SshConfigWarning>[];
  String? _errorMessage;
  bool _isSaving = false;

  Future<void> _pickConfigFile() async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await ref
        .read(deviceFilePickerProvider)
        .pickFile(dialogTitle: l10n.sshConfigImportTitle);
    if (picked == null || !mounted) {
      return;
    }

    final session = ref
        .read(sshConfigImportServiceProvider)
        .parseBytes(picked.bytes);
    setState(() {
      _drafts = session.drafts.toList();
      _globalWarnings = session.globalWarnings;
      _errorMessage = null;
    });
  }

  Future<void> _importKeyForDraft(int index) async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await ref
        .read(deviceFilePickerProvider)
        .pickFile(dialogTitle: l10n.sshKeysImportDialogTitle);
    if (picked == null || !mounted) {
      return;
    }

    try {
      final imported = await ref
          .read(sshKeysControllerProvider.notifier)
          .importKey(name: picked.name, keyBytes: picked.bytes);
      if (!mounted) {
        return;
      }
      setState(() {
        final list = _drafts!;
        list[index] = list[index].copyWith(sshKeyId: imported.id);
        _errorMessage = null;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() => _errorMessage = l10n.sshKeysInvalidKeyError);
    }
  }

  Future<void> _saveSelected() async {
    final l10n = AppLocalizations.of(context)!;
    final drafts = _drafts;
    if (drafts == null) {
      return;
    }
    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });
    try {
      final saved = await ref
          .read(sshConfigImportServiceProvider)
          .saveSelected(drafts);
      await ref.read(serversControllerProvider.notifier).refresh();
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.sshConfigSavedMessage(saved.length))),
      );
      context.pop();
    } on ServerValidationException {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
        _errorMessage = l10n.sshConfigValidationError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;
    final colors = context.colors;
    final drafts = _drafts;
    final selectedCount = drafts?.where((d) => d.selected).length ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sshConfigImportTitle),
        actions: <Widget>[
          IconButton(
            key: const Key('ssh_config_pick_file_button'),
            tooltip: l10n.sshConfigPickFileAction,
            icon: const Icon(Icons.file_open_outlined),
            onPressed: _pickConfigFile,
          ),
        ],
      ),
      body: drafts == null
          ? AppEmptyState(
              icon: Icons.description_outlined,
              title: l10n.sshConfigEmptyTitle,
              description: l10n.sshConfigEmptyDescription,
              action: AppButton(
                key: const Key('ssh_config_empty_pick_button'),
                label: l10n.sshConfigPickFileAction,
                leadingIcon: Icons.file_open_outlined,
                onPressed: _pickConfigFile,
              ),
            )
          : ListView(
              padding: EdgeInsetsDirectional.fromSTEB(
                spacing.screenHorizontal,
                spacing.md,
                spacing.screenHorizontal,
                spacing.xl + 56,
              ),
              children: <Widget>[
                if (_errorMessage != null) ...<Widget>[
                  AppSurfaceCard(
                    child: Text(
                      _errorMessage!,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colors.destructive),
                    ),
                  ),
                  SizedBox(height: spacing.md),
                ],
                if (_globalWarnings.isNotEmpty) ...<Widget>[
                  AppSurfaceCard(
                    key: const Key('ssh_config_global_warnings'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AppStatusBadge(
                          label: l10n.sshConfigWarningsTitle,
                          tone: AppStatusTone.warning,
                          icon: Icons.warning_amber_outlined,
                        ),
                        SizedBox(height: spacing.xs),
                        for (final warning in _globalWarnings)
                          Padding(
                            padding: EdgeInsets.only(bottom: spacing.xxs),
                            child: Text(
                              _warningMessage(l10n, warning),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: colors.foreground),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: spacing.md),
                ],
                if (drafts.isEmpty)
                  AppEmptyState(
                    icon: Icons.info_outline,
                    title: l10n.sshConfigNoEntries,
                    description: l10n.sshConfigEmptyDescription,
                  )
                else
                  for (var i = 0; i < drafts.length; i++) ...<Widget>[
                    _DraftCard(
                      index: i,
                      draft: drafts[i],
                      onChanged: (updated) {
                        setState(() => _drafts![i] = updated);
                      },
                      onImportKey: () => _importKeyForDraft(i),
                      warningFormatter: (w) => _warningMessage(l10n, w),
                    ),
                    SizedBox(height: spacing.sm),
                  ],
              ],
            ),
      bottomNavigationBar: drafts == null || drafts.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: spacing.screenHorizontal,
                  vertical: spacing.sm,
                ),
                child: AppButton(
                  key: const Key('ssh_config_save_selected_button'),
                  label: l10n.sshConfigSaveSelectedAction(selectedCount),
                  isLoading: _isSaving,
                  onPressed: selectedCount == 0 || _isSaving
                      ? null
                      : _saveSelected,
                ),
              ),
            ),
    );
  }

  String _warningMessage(AppLocalizations l10n, SshConfigWarning warning) {
    return switch (warning.code) {
      SshConfigWarningCode.proxyJumpUnsupported =>
        l10n.sshConfigProxyJumpWarning,
      SshConfigWarningCode.includeUnsupported => l10n.sshConfigIncludeWarning,
      SshConfigWarningCode.wildcardHostSkipped => l10n.sshConfigWildcardWarning(
        warning.detail ?? warning.directive,
      ),
      SshConfigWarningCode.invalidPort => l10n.sshConfigInvalidPortWarning(
        warning.detail ?? '',
      ),
      SshConfigWarningCode.unsupportedDirective =>
        l10n.sshConfigUnsupportedDirectiveWarning(warning.directive),
    };
  }
}

class _DraftCard extends StatelessWidget {
  const _DraftCard({
    required this.index,
    required this.draft,
    required this.onChanged,
    required this.onImportKey,
    required this.warningFormatter,
  });

  final int index;
  final ImportableServerDraft draft;
  final ValueChanged<ImportableServerDraft> onChanged;
  final VoidCallback onImportKey;
  final String Function(SshConfigWarning warning) warningFormatter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;

    return AppSurfaceCard(
      key: Key('ssh_config_entry_$index'),
      selected: draft.selected,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: draft.selected,
            onChanged: (value) =>
                onChanged(draft.copyWith(selected: value ?? false)),
            title: Text(draft.alias),
          ),
          if (draft.warnings.isNotEmpty) ...<Widget>[
            for (final warning in draft.warnings)
              Padding(
                padding: EdgeInsets.only(bottom: spacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      Icons.warning_amber_outlined,
                      size: 18,
                      color:
                          warning.code ==
                              SshConfigWarningCode.proxyJumpUnsupported
                          ? colors.destructive
                          : colors.warning,
                    ),
                    SizedBox(width: spacing.xs),
                    Expanded(
                      child: Text(
                        warningFormatter(warning),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color:
                              warning.code ==
                                  SshConfigWarningCode.proxyJumpUnsupported
                              ? colors.destructive
                              : colors.warning,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          TextFormField(
            initialValue: draft.name,
            decoration: InputDecoration(labelText: l10n.serverFieldNameLabel),
            onChanged: (value) => onChanged(draft.copyWith(name: value)),
          ),
          SizedBox(height: spacing.sm),
          LtrBoundary(
            child: TextFormField(
              initialValue: draft.host,
              decoration: InputDecoration(labelText: l10n.serverFieldHostLabel),
              onChanged: (value) => onChanged(draft.copyWith(host: value)),
            ),
          ),
          SizedBox(height: spacing.sm),
          Row(
            children: <Widget>[
              Expanded(
                child: LtrBoundary(
                  child: TextFormField(
                    initialValue: draft.port.toString(),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l10n.serverFieldPortLabel,
                    ),
                    onChanged: (value) {
                      final parsed = int.tryParse(value.trim());
                      if (parsed != null) {
                        onChanged(draft.copyWith(port: parsed));
                      }
                    },
                  ),
                ),
              ),
              SizedBox(width: spacing.sm),
              Expanded(
                flex: 2,
                child: LtrBoundary(
                  child: TextFormField(
                    initialValue: draft.username,
                    decoration: InputDecoration(
                      labelText: l10n.serverFieldUsernameLabel,
                    ),
                    onChanged: (value) =>
                        onChanged(draft.copyWith(username: value)),
                  ),
                ),
              ),
            ],
          ),
          if (draft.identityFileHint != null) ...<Widget>[
            SizedBox(height: spacing.sm),
            LtrBoundary(
              child: Text(
                '${l10n.sshConfigIdentityHintLabel}: ${draft.identityFileHint}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontFamily: 'monospace',
                  color: colors.mutedForeground,
                ),
              ),
            ),
          ],
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              if (draft.sshKeyId != null)
                AppStatusBadge(
                  label: l10n.sshConfigKeyLinkedLabel,
                  tone: AppStatusTone.success,
                  icon: Icons.check_circle_outline,
                ),
              AppButton(
                label: l10n.sshConfigImportKeyFileAction,
                variant: AppButtonVariant.outlined,
                leadingIcon: Icons.vpn_key_outlined,
                onPressed: onImportKey,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
