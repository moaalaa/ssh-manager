import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/security/screen_security_service.dart';
import 'app_lock_providers.dart';

/// Enables Android `FLAG_SECURE` ONLY while mounted on sensitive screens
/// (App Lock PIN setup/unlock, secret reveal), never globally.
class SensitiveScreenGuard extends ConsumerStatefulWidget {
  const SensitiveScreenGuard({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<SensitiveScreenGuard> createState() =>
      _SensitiveScreenGuardState();
}

class _SensitiveScreenGuardState extends ConsumerState<SensitiveScreenGuard> {
  late final ScreenSecurityCoordinator _coordinator;

  @override
  void initState() {
    super.initState();
    _coordinator = ref.read(screenSecurityCoordinatorProvider);
    _coordinator.acquire();
  }

  @override
  void dispose() {
    _coordinator.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
