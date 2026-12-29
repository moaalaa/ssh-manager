import 'dart:convert';

import '../../ssh/domain/auth_method.dart';
import '../../ssh/domain/ssh_config_parser.dart';
import 'server.dart';
import 'server_management_service.dart';
import 'server_validator.dart';

/// Editable candidate entry derived from an OpenSSH `~/.ssh/config` file.
class ImportableServerDraft {
  const ImportableServerDraft({
    required this.alias,
    required this.selected,
    required this.name,
    required this.host,
    required this.port,
    required this.username,
    this.identityFileHint,
    this.sshKeyId,
    this.warnings = const <SshConfigWarning>[],
  });

  final String alias;
  final bool selected;
  final String name;
  final String host;
  final int port;
  final String username;
  final String? identityFileHint;
  final String? sshKeyId;
  final List<SshConfigWarning> warnings;

  bool get hasUnsupportedProxyJump =>
      warnings.any((w) => w.code == SshConfigWarningCode.proxyJumpUnsupported);

  ImportableServerDraft copyWith({
    bool? selected,
    String? name,
    String? host,
    int? port,
    String? username,
    String? identityFileHint,
    String? sshKeyId,
    bool clearSshKey = false,
  }) {
    return ImportableServerDraft(
      alias: alias,
      selected: selected ?? this.selected,
      name: name ?? this.name,
      host: host ?? this.host,
      port: port ?? this.port,
      username: username ?? this.username,
      identityFileHint: identityFileHint ?? this.identityFileHint,
      sshKeyId: clearSshKey ? null : (sshKeyId ?? this.sshKeyId),
      warnings: warnings,
    );
  }
}

/// Prepared review bundle for the SSH Config Import screen.
class SshConfigImportSession {
  const SshConfigImportSession({
    required this.drafts,
    required this.globalWarnings,
  });

  final List<ImportableServerDraft> drafts;
  final List<SshConfigWarning> globalWarnings;
}

/// Coordinates parsing OpenSSH `~/.ssh/config`, preserving warnings (including
/// unsupported `ProxyJump`), and saving user-reviewed server entries.
class SshConfigImportService {
  const SshConfigImportService({
    required this._serverManagementService,
    this.parser = const SshConfigParser(),
  });

  final ServerManagementService _serverManagementService;
  final SshConfigParser parser;

  SshConfigImportSession parseBytes(List<int> bytes) {
    final content = utf8.decode(bytes, allowMalformed: true);
    return parseString(content);
  }

  SshConfigImportSession parseString(String content) {
    final parsed = parser.parse(content);
    final drafts = parsed.entries
        .map((entry) {
          // Entries using unsupported ProxyJump start unselected so users
          // never accidentally save an incomplete connection config.
          final autoSelect = !entry.hasUnsupportedProxyJump;
          return ImportableServerDraft(
            alias: entry.alias,
            selected: autoSelect,
            name: entry.alias,
            host: entry.hostName,
            port: entry.port,
            username: entry.user ?? '',
            identityFileHint: entry.identityFile,
            warnings: entry.warnings,
          );
        })
        .toList(growable: false);
    return SshConfigImportSession(
      drafts: drafts,
      globalWarnings: parsed.globalWarnings,
    );
  }

  /// Saves all selected valid entries. Throws [ServerValidationException] if
  /// any selected entry is missing required fields (e.g., username or key).
  Future<List<Server>> saveSelected(List<ImportableServerDraft> drafts) async {
    final saved = <Server>[];
    for (final item in drafts.where((d) => d.selected)) {
      final server = await _serverManagementService.saveServer(
        ServerDraft(
          name: item.name,
          host: item.host,
          port: item.port,
          username: item.username,
          authMethod: AuthMethod.privateKey,
          sshKeyId: item.sshKeyId,
        ),
      );
      saved.add(server);
    }
    return saved;
  }
}
