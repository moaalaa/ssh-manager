import '../../ssh/domain/auth_method.dart';

/// Field-level validation codes for Add/Edit Server forms.
enum ServerValidationErrorCode {
  nameRequired('name_required'),
  nameTooLong('name_too_long'),
  hostRequired('host_required'),
  hostInvalid('host_invalid'),
  portInvalid('port_invalid'),
  usernameRequired('username_required'),
  usernameInvalid('username_invalid'),
  passwordRequired('password_required'),
  sshKeyRequired('ssh_key_required');

  const ServerValidationErrorCode(this.value);

  final String value;
}

/// Transient, unsaved form draft used for both validation and Test Connection.
///
/// Never prints [password] in [toString].
class ServerDraft {
  const ServerDraft({
    this.existingServerId,
    required this.name,
    required this.host,
    required this.port,
    required this.username,
    required this.authMethod,
    this.password,
    this.hasExistingSavedPassword = false,
    this.sshKeyId,
    this.groupId,
    this.tagIds = const <String>[],
  });

  final String? existingServerId;
  final String name;
  final String host;
  final int? port;
  final String username;
  final AuthMethod authMethod;
  final String? password;
  final bool hasExistingSavedPassword;
  final String? sshKeyId;
  final String? groupId;
  final List<String> tagIds;

  @override
  String toString() {
    return 'ServerDraft(existingServerId: $existingServerId, name: $name, '
        'host: $host, port: $port, username: $username, '
        'authMethod: ${authMethod.value}, '
        'hasPasswordInput: ${password != null && password!.isNotEmpty}, '
        'hasExistingSavedPassword: $hasExistingSavedPassword, '
        'sshKeyId: $sshKeyId, groupId: $groupId, tagCount: ${tagIds.length})';
  }
}

class ServerValidationResult {
  const ServerValidationResult(this.errors);

  final Set<ServerValidationErrorCode> errors;

  bool get isValid => errors.isEmpty;
}

/// Pure-Dart validator for [ServerDraft] inputs.
class ServerValidator {
  const ServerValidator();

  static const int maxNameLength = 100;
  static final RegExp _whitespaceOrControl = RegExp(r'[\s\x00-\x1F\x7F]');

  ServerValidationResult validate(ServerDraft draft) {
    final errors = <ServerValidationErrorCode>{};

    final trimmedName = draft.name.trim();
    if (trimmedName.isEmpty) {
      errors.add(ServerValidationErrorCode.nameRequired);
    } else if (trimmedName.length > maxNameLength) {
      errors.add(ServerValidationErrorCode.nameTooLong);
    }

    final trimmedHost = draft.host.trim();
    if (trimmedHost.isEmpty) {
      errors.add(ServerValidationErrorCode.hostRequired);
    } else if (_whitespaceOrControl.hasMatch(trimmedHost)) {
      errors.add(ServerValidationErrorCode.hostInvalid);
    }

    final port = draft.port;
    if (port == null || port < 1 || port > 65535) {
      errors.add(ServerValidationErrorCode.portInvalid);
    }

    final trimmedUser = draft.username.trim();
    if (trimmedUser.isEmpty) {
      errors.add(ServerValidationErrorCode.usernameRequired);
    } else if (_whitespaceOrControl.hasMatch(trimmedUser)) {
      errors.add(ServerValidationErrorCode.usernameInvalid);
    }

    switch (draft.authMethod) {
      case AuthMethod.password:
        final hasNewPassword =
            draft.password != null && draft.password!.isNotEmpty;
        if (!hasNewPassword && !draft.hasExistingSavedPassword) {
          errors.add(ServerValidationErrorCode.passwordRequired);
        }
      case AuthMethod.privateKey:
        if (draft.sshKeyId == null || draft.sshKeyId!.trim().isEmpty) {
          errors.add(ServerValidationErrorCode.sshKeyRequired);
        }
    }

    return ServerValidationResult(
      Set<ServerValidationErrorCode>.unmodifiable(errors),
    );
  }
}
