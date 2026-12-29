import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:xterm3/xterm.dart' as xterm;

import '../../../app/bootstrap/app_preferences_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../app_lock/presentation/app_lock_providers.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../../terminal/data/drift_terminal_tab_repository.dart';
import '../../terminal/domain/terminal_session_state.dart';
import '../../terminal/domain/terminal_tab_repository.dart';
import '../../terminal/presentation/terminal_providers.dart';
import '../data/method_channel_background_session_bridge.dart';
import '../domain/active_session_entry.dart';
import '../domain/background_session_bridge.dart';
import '../domain/session_registry.dart';

/// Platform bridge provider (overridable with fake in tests).
final backgroundSessionBridgeProvider = Provider<BackgroundSessionBridge>(
  (ref) => const MethodChannelBackgroundSessionBridge(),
);

/// Drift-backed persisted Terminal Tab repository (schema v4).
final terminalTabRepositoryProvider = Provider<TerminalTabRepository>(
  (ref) => DriftTerminalTabRepository(ref.watch(appDatabaseProvider)),
);

/// In-memory cache of `xterm3` emulator & controller instances per `tabId`.
///
/// Never persisted to disk; disposed cleanly when a tab is closed or the
/// provider scope tears down.
class TerminalEmulatorCache {
  final Map<
    String,
    ({xterm.Terminal terminal, xterm.TerminalController controller})
  >
  _cache =
      <
        String,
        ({xterm.Terminal terminal, xterm.TerminalController controller})
      >{};

  ({xterm.Terminal terminal, xterm.TerminalController controller}) getOrCreate({
    required String tabId,
    required int maxScrollbackLines,
    required void Function(String data) onOutput,
    required void Function(int cols, int rows) onResize,
  }) {
    final existing = _cache[tabId];
    if (existing != null) {
      return existing;
    }
    final terminal = xterm.Terminal(
      maxLines: maxScrollbackLines.clamp(
        TerminalSessionState.minScrollbackLines,
        TerminalSessionState.maxScrollbackLinesLimit,
      ),
      allowRemoteResize: false,
      onOutput: onOutput,
      onResize: (width, height, _, _) => onResize(width, height),
    );
    final controller = xterm.TerminalController();
    final entry = (terminal: terminal, controller: controller);
    _cache[tabId] = entry;
    return entry;
  }

  void writeOutput(String tabId, String chunk) {
    _cache[tabId]?.terminal.write(chunk);
  }

  void remove(String tabId) {
    final removed = _cache.remove(tabId);
    if (removed == null) {
      return;
    }
    final binding = WidgetsBinding.instance;
    if (binding.schedulerPhase != SchedulerPhase.idle ||
        binding.hasScheduledFrame) {
      binding.addPostFrameCallback((_) => removed.controller.dispose());
    } else {
      removed.controller.dispose();
    }
  }

  void disposeAll() {
    for (final entry in _cache.values) {
      entry.controller.dispose();
    }
    _cache.clear();
  }
}

final terminalEmulatorCacheProvider = Provider<TerminalEmulatorCache>((ref) {
  final cache = TerminalEmulatorCache();
  ref.onDispose(cache.disposeAll);
  return cache;
});

/// Single app-wide [SessionRegistry] owning all tabs and live PTY sessions.
final sessionRegistryProvider = Provider<SessionRegistry>((ref) {
  final cache = ref.watch(terminalEmulatorCacheProvider);
  final registry = SessionRegistry(
    tabRepository: ref.watch(terminalTabRepositoryProvider),
    ptyTransport: ref.watch(terminalPtyTransportProvider),
    trustVerifier: ref.watch(hostTrustVerifierProvider),
    diagnostics: ref.watch(diagnosticRepositoryProvider),
    redactor: ref.watch(secretRedactorProvider),
    backgroundBridge: ref.watch(backgroundSessionBridgeProvider),
    idGenerator: ref.watch(idGeneratorProvider),
    clock: ref.watch(clockProvider),
    getMaxActiveSessions: () =>
        ref.read(appPreferencesControllerProvider).value?.maxActiveSessions ??
        AppPreferences.defaultMaxActiveSessions,
    onTabClosed: cache.remove,
    onTabOutputChunk: cache.writeOutput,
  );
  ref.onDispose(registry.dispose);
  return registry;
});

/// Stream of live/connecting SSH sessions across all Servers, Projects & Tabs.
final activeSessionsStreamProvider = StreamProvider<List<ActiveSessionEntry>>((
  ref,
) async* {
  final registry = ref.watch(sessionRegistryProvider);
  yield registry.activeSessions;
  yield* registry.activeSessionsStream;
});
