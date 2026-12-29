import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../domain/app_lock_service.dart';
import 'app_lock_providers.dart';
import 'sensitive_screen_guard.dart';

/// Mandatory unlock gate offering biometric authentication (when enabled and
/// available) with PIN fallback and truthful progressive cooldown feedback.
class AppLockScreen extends ConsumerStatefulWidget {
  const AppLockScreen({super.key});

  @override
  ConsumerState<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends ConsumerState<AppLockScreen> {
  final TextEditingController _pinController = TextEditingController();
  bool _verifying = false;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _unlockWithPin() async {
    setState(() => _verifying = true);
    final unlocked = await ref
        .read(appLockControllerProvider.notifier)
        .unlockWithPin(_pinController.text.trim());
    if (mounted) {
      if (!unlocked) {
        _pinController.clear();
      }
      setState(() => _verifying = false);
    }
  }

  Future<void> _unlockWithBiometrics(String reason) async {
    setState(() => _verifying = true);
    await ref
        .read(appLockControllerProvider.notifier)
        .unlockWithBiometrics(localizedReason: reason);
    if (mounted) {
      setState(() => _verifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final lockState = ref.watch(appLockControllerProvider).value;
    final now = ref.read(clockProvider).now().toUtc();
    final lockoutUntil = lockState?.config.lockoutUntil;
    final remainingSeconds =
        (lockoutUntil != null && now.isBefore(lockoutUntil))
        ? lockoutUntil.difference(now).inSeconds.clamp(1, 3600)
        : 0;
    final isLockedOut = remainingSeconds > 0;
    final errorMessage = _errorText(
      l10n,
      lockState?.errorCode,
      remainingSeconds,
    );

    return PopScope(
      canPop: false,
      child: SensitiveScreenGuard(
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text(l10n.appLockUnlockTitle),
          ),
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: spacing.screenHorizontal,
                  vertical: spacing.md,
                ),
                child: AppSurfaceCard(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Icon(Icons.lock_outline, size: 40, color: colors.accent),
                      SizedBox(height: spacing.md),
                      Semantics(
                        header: true,
                        child: Text(
                          l10n.appLockUnlockHeading,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: colors.foreground,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      SizedBox(height: spacing.xs),
                      Text(
                        l10n.appLockUnlockSubtitle,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: colors.mutedForeground),
                      ),
                      SizedBox(height: spacing.lg),
                      TextField(
                        key: const Key('app_lock_unlock_pin_field'),
                        controller: _pinController,
                        enabled: !isLockedOut && !_verifying,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        maxLength: AppLockService.maxPinLength,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onSubmitted: (_) => _unlockWithPin(),
                        decoration: InputDecoration(
                          labelText: l10n.appLockPinLabel,
                          counterText: '',
                        ),
                      ),
                      if (errorMessage != null) ...<Widget>[
                        SizedBox(height: spacing.sm),
                        Text(
                          errorMessage,
                          key: const Key('app_lock_unlock_error'),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: colors.destructive),
                        ),
                      ],
                      SizedBox(height: spacing.lg),
                      Center(
                        child: AppButton(
                          key: const Key('app_lock_unlock_pin_button'),
                          label: l10n.appLockUnlockAction,
                          leadingIcon: Icons.lock_open_outlined,
                          isLoading: _verifying,
                          onPressed: isLockedOut ? null : _unlockWithPin,
                        ),
                      ),
                      if (lockState?.canUseBiometrics ?? false) ...<Widget>[
                        SizedBox(height: spacing.sm),
                        Center(
                          child: AppButton(
                            key: const Key('app_lock_biometric_button'),
                            label: l10n.appLockBiometricAction,
                            variant: AppButtonVariant.outlined,
                            leadingIcon: Icons.fingerprint,
                            onPressed: _verifying
                                ? null
                                : () => _unlockWithBiometrics(
                                    l10n.appLockBiometricReason,
                                  ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _errorText(
    AppLocalizations l10n,
    AppLockErrorCode? code,
    int remainingSeconds,
  ) {
    if (remainingSeconds > 0 || code == AppLockErrorCode.lockedOut) {
      return l10n.appLockErrorLockedOut(
        remainingSeconds > 0 ? remainingSeconds : 30,
      );
    }
    return switch (code) {
      AppLockErrorCode.incorrectPin => l10n.appLockErrorIncorrectPin,
      AppLockErrorCode.biometricsFailed => l10n.appLockErrorBiometricFailed,
      AppLockErrorCode.biometricsUnavailable =>
        l10n.appLockErrorBiometricUnavailable,
      _ => null,
    };
  }
}
