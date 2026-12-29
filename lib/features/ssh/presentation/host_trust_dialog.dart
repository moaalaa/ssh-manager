import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../domain/host_fingerprint.dart';

/// Displays the remote server's SSH host key fingerprint for explicit user
/// review on first connection or when a previously trusted fingerprint changes.
///
/// Returns `true` only if the user explicitly confirms trust; returns `false`
/// on cancel or system back press.
Future<bool> showHostTrustDialog({
  required BuildContext context,
  required HostTrustDecision decision,
}) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => _HostTrustDialog(decision: decision),
  );
  return result ?? false;
}

class _HostTrustDialog extends StatelessWidget {
  const _HostTrustDialog({required this.decision});

  final HostTrustDecision decision;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final radii = context.radii;
    final textTheme = Theme.of(context).textTheme;
    final isChanged = decision.isChanged;

    return AlertDialog(
      title: Text(
        isChanged ? l10n.hostTrustChangedTitle : l10n.hostTrustFirstTitle,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppStatusBadge(
              label: isChanged
                  ? l10n.hostTrustChangedBadge
                  : l10n.hostTrustFirstBadge,
              tone: isChanged ? AppStatusTone.destructive : AppStatusTone.info,
              icon: isChanged
                  ? Icons.gpp_bad_outlined
                  : Icons.verified_user_outlined,
            ),
            SizedBox(height: spacing.sm),
            Text(
              isChanged
                  ? l10n.hostTrustChangedDescription
                  : l10n.hostTrustFirstDescription,
              style: textTheme.bodyMedium?.copyWith(color: colors.foreground),
            ),
            SizedBox(height: spacing.md),
            Text(
              l10n.hostTrustEndpointLabel,
              style: textTheme.labelSmall?.copyWith(
                color: colors.mutedForeground,
              ),
            ),
            SizedBox(height: spacing.xxs),
            LtrBoundary(
              child: SelectableText(
                '${decision.host}:${decision.port} (${decision.presentedKeyType})',
                style: textTheme.bodyMedium?.copyWith(
                  fontFamily: 'monospace',
                  color: colors.foreground,
                ),
              ),
            ),
            if (isChanged && decision.existingTrusted != null) ...<Widget>[
              SizedBox(height: spacing.md),
              Text(
                l10n.hostTrustPreviousFingerprintLabel,
                style: textTheme.labelSmall?.copyWith(
                  color: colors.mutedForeground,
                ),
              ),
              SizedBox(height: spacing.xxs),
              _FingerprintBox(
                fingerprint: decision.existingTrusted!.fingerprint,
                backgroundColor: colors.surface,
                borderRadius: radii.control,
              ),
            ],
            SizedBox(height: spacing.md),
            Text(
              isChanged
                  ? l10n.hostTrustNewFingerprintLabel
                  : l10n.hostTrustFingerprintLabel,
              style: textTheme.labelSmall?.copyWith(
                color: colors.mutedForeground,
              ),
            ),
            SizedBox(height: spacing.xxs),
            _FingerprintBox(
              fingerprint: decision.presentedFingerprint,
              backgroundColor: colors.surface,
              borderRadius: radii.control,
            ),
          ],
        ),
      ),
      actions: <Widget>[
        AppButton(
          key: const Key('host_trust_cancel_button'),
          label: l10n.actionCancel,
          variant: AppButtonVariant.ghost,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        AppButton(
          key: const Key('host_trust_confirm_button'),
          label: isChanged
              ? l10n.hostTrustReplaceAction
              : l10n.hostTrustAcceptAction,
          variant: isChanged
              ? AppButtonVariant.destructive
              : AppButtonVariant.primary,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}

class _FingerprintBox extends StatelessWidget {
  const _FingerprintBox({
    required this.fingerprint,
    required this.backgroundColor,
    required this.borderRadius,
  });

  final String fingerprint;
  final Color backgroundColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;

    return LtrBoundary(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(spacing.sm),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: SelectableText(
          fingerprint,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(fontFamily: 'monospace', color: colors.foreground),
        ),
      ),
    );
  }
}
