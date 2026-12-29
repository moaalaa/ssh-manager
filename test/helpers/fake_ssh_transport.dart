import 'package:ssh_manager/core/storage/models/ssh_key_metadata.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';

/// Configurable fake [SshTransport] for automated tests (never opens sockets).
class FakeSshTransport implements SshTransport {
  FakeSshTransport({
    this.presentedHostKeyType = 'ssh-ed25519',
    this.presentedFingerprint = 'SHA256:FAKEFINGERPRINT1234567890',
    this.nextTestResult = const SshTestResult.success(),
    this.nextKeyInspection = const SshKeyInspection(
      isValid: true,
      keyType: SshKeyType.ed25519,
      isEncrypted: false,
      passphraseRequired: false,
      fingerprint: 'SHA256:FAKEKEYFINGERPRINT1234567890',
    ),
    this.invokeHostKeyCallback = true,
  });

  String presentedHostKeyType;
  String presentedFingerprint;
  SshTestResult nextTestResult;
  SshKeyInspection nextKeyInspection;
  bool invokeHostKeyCallback;

  /// Optional custom handler for dynamic per-call inspection behavior.
  SshKeyInspection Function(List<int> keyBytes, String? passphrase)?
  inspectHandler;

  /// Optional custom handler for dynamic per-call connection test behavior.
  Future<SshTestResult> Function(
    SshConnectionRequest request,
    HostKeyVerifyCallback onVerifyHostKey,
  )?
  testHandler;

  final List<SshConnectionRequest> recordedRequests = <SshConnectionRequest>[];
  int hostKeyCallbackCalls = 0;

  @override
  Future<SshTestResult> testConnection(
    SshConnectionRequest request, {
    required HostKeyVerifyCallback onVerifyHostKey,
  }) async {
    recordedRequests.add(request);
    final custom = testHandler;
    if (custom != null) {
      return custom(request, onVerifyHostKey);
    }

    if (invokeHostKeyCallback) {
      hostKeyCallbackCalls++;
      final accepted = await onVerifyHostKey(
        presentedHostKeyType,
        presentedFingerprint,
      );
      if (!accepted) {
        return const SshTestResult.failure(
          failureKind: SshTestFailureKind.hostUntrusted,
          sanitizedDetail: 'Host key rejected by callback.',
        );
      }
    }
    return nextTestResult;
  }

  @override
  Future<SshKeyInspection> inspectPrivateKey(
    List<int> keyBytes, {
    String? passphrase,
  }) async {
    final custom = inspectHandler;
    if (custom != null) {
      return custom(keyBytes, passphrase);
    }
    return nextKeyInspection;
  }
}
