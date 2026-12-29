/// Explicit warning codes emitted while parsing OpenSSH `~/.ssh/config`.
///
/// Serialized exclusively by explicit stable string [value] — never `.index`.
enum SshConfigWarningCode {
  proxyJumpUnsupported('proxy_jump_unsupported'),
  includeUnsupported('include_unsupported'),
  wildcardHostSkipped('wildcard_host_skipped'),
  invalidPort('invalid_port'),
  unsupportedDirective('unsupported_directive');

  const SshConfigWarningCode(this.value);

  final String value;

  static SshConfigWarningCode fromValue(String value) {
    return SshConfigWarningCode.values.firstWhere(
      (code) => code.value == value,
      orElse: () =>
          throw FormatException('Unknown SshConfigWarningCode: $value'),
    );
  }
}

/// Actionable warning produced during SSH config parsing (never swallowed).
class SshConfigWarning {
  const SshConfigWarning({
    required this.code,
    required this.lineNumber,
    required this.directive,
    this.detail,
  });

  final SshConfigWarningCode code;
  final int lineNumber;
  final String directive;
  final String? detail;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SshConfigWarning &&
            other.code == code &&
            other.lineNumber == lineNumber &&
            other.directive == directive &&
            other.detail == detail);
  }

  @override
  int get hashCode => Object.hash(code, lineNumber, directive, detail);
}

/// Parsed OpenSSH config host entry for the documented subset (`ADR-0010`).
class SshConfigEntry {
  const SshConfigEntry({
    required this.alias,
    required this.hostName,
    required this.port,
    this.user,
    this.identityFile,
    this.warnings = const <SshConfigWarning>[],
  });

  final String alias;
  final String hostName;
  final int port;
  final String? user;
  final String? identityFile;
  final List<SshConfigWarning> warnings;

  bool get hasUnsupportedProxyJump =>
      warnings.any((w) => w.code == SshConfigWarningCode.proxyJumpUnsupported);
}

/// Output of parsing an OpenSSH config file.
class SshConfigParseResult {
  const SshConfigParseResult({
    required this.entries,
    required this.globalWarnings,
  });

  final List<SshConfigEntry> entries;
  final List<SshConfigWarning> globalWarnings;
}

/// Pure-Dart parser for the supported OpenSSH `~/.ssh/config` subset:
/// `Host`, `HostName`, `Port`, `User`, and `IdentityFile`.
///
/// Explicitly reports unsupported directives (`ProxyJump`, `Include`, wildcard
/// host patterns, invalid ports, and unknown directives) rather than silently
/// ignoring them (`ADR-0010` / `SSHM-13`).
class SshConfigParser {
  const SshConfigParser();

  static const Set<String> _supportedDirectives = <String>{
    'host',
    'hostname',
    'port',
    'user',
    'identityfile',
  };

  SshConfigParseResult parse(String content) {
    final globalWarnings = <SshConfigWarning>[];
    final entries = <SshConfigEntry>[];

    List<_MutableEntry>? currentBlock;
    final lines = content.split(RegExp(r'\r?\n'));

    for (var i = 0; i < lines.length; i++) {
      final lineNumber = i + 1;
      final stripped = _stripComment(lines[i]).trim();
      if (stripped.isEmpty) {
        continue;
      }

      final parsed = _splitDirective(stripped);
      if (parsed == null) {
        continue;
      }
      final directive = parsed.$1;
      final lower = directive.toLowerCase();
      final value = _stripOuterQuotes(parsed.$2.trim());

      if (lower == 'host') {
        if (currentBlock != null) {
          entries.addAll(currentBlock.map((e) => e.build()));
        }
        final aliases = _tokenize(parsed.$2);
        currentBlock = <_MutableEntry>[];
        for (final alias in aliases) {
          final cleaned = _stripOuterQuotes(alias);
          if (cleaned.isEmpty) {
            continue;
          }
          if (cleaned.contains('*') || cleaned.contains('?')) {
            globalWarnings.add(
              SshConfigWarning(
                code: SshConfigWarningCode.wildcardHostSkipped,
                lineNumber: lineNumber,
                directive: directive,
                detail: cleaned,
              ),
            );
            continue;
          }
          currentBlock.add(_MutableEntry(alias: cleaned));
        }
        continue;
      }

      if (lower == 'include') {
        final warning = SshConfigWarning(
          code: SshConfigWarningCode.includeUnsupported,
          lineNumber: lineNumber,
          directive: directive,
          detail: value,
        );
        globalWarnings.add(warning);
        continue;
      }

      if (lower == 'proxyjump') {
        final warning = SshConfigWarning(
          code: SshConfigWarningCode.proxyJumpUnsupported,
          lineNumber: lineNumber,
          directive: directive,
          detail: value,
        );
        if (currentBlock == null || currentBlock.isEmpty) {
          globalWarnings.add(warning);
        } else {
          for (final entry in currentBlock) {
            entry.warnings.add(warning);
          }
        }
        continue;
      }

      if (!_supportedDirectives.contains(lower)) {
        final warning = SshConfigWarning(
          code: SshConfigWarningCode.unsupportedDirective,
          lineNumber: lineNumber,
          directive: directive,
          detail: value.isEmpty ? null : value,
        );
        if (currentBlock == null || currentBlock.isEmpty) {
          globalWarnings.add(warning);
        } else {
          for (final entry in currentBlock) {
            entry.warnings.add(warning);
          }
        }
        continue;
      }

      if (currentBlock == null || currentBlock.isEmpty) {
        continue;
      }

      switch (lower) {
        case 'hostname':
          for (final entry in currentBlock) {
            entry.hostName ??= value;
          }
        case 'port':
          final parsedPort = int.tryParse(value);
          if (parsedPort == null || parsedPort < 1 || parsedPort > 65535) {
            final warning = SshConfigWarning(
              code: SshConfigWarningCode.invalidPort,
              lineNumber: lineNumber,
              directive: directive,
              detail: value,
            );
            for (final entry in currentBlock) {
              entry.warnings.add(warning);
            }
          } else {
            for (final entry in currentBlock) {
              entry.port ??= parsedPort;
            }
          }
        case 'user':
          for (final entry in currentBlock) {
            entry.user ??= value;
          }
        case 'identityfile':
          for (final entry in currentBlock) {
            entry.identityFile ??= value;
          }
      }
    }

    if (currentBlock != null) {
      entries.addAll(currentBlock.map((e) => e.build()));
    }

    return SshConfigParseResult(
      entries: List<SshConfigEntry>.unmodifiable(entries),
      globalWarnings: List<SshConfigWarning>.unmodifiable(globalWarnings),
    );
  }

  String _stripComment(String line) {
    var inSingle = false;
    var inDouble = false;
    for (var i = 0; i < line.length; i++) {
      final char = line[i];
      if (char == "'" && !inDouble) {
        inSingle = !inSingle;
      } else if (char == '"' && !inSingle) {
        inDouble = !inDouble;
      } else if (char == '#' && !inSingle && !inDouble) {
        return line.substring(0, i);
      }
    }
    return line;
  }

  (String, String)? _splitDirective(String line) {
    final match = RegExp(r'^([A-Za-z][A-Za-z0-9]*)(?:\s*=\s*|\s+)(.*)$')
        .firstMatch(line);
    if (match == null) {
      return null;
    }
    return (match.group(1)!, match.group(2)!);
  }

  List<String> _tokenize(String raw) {
    final tokens = <String>[];
    final current = StringBuffer();
    var inSingle = false;
    var inDouble = false;

    for (var i = 0; i < raw.length; i++) {
      final char = raw[i];
      if (char == "'" && !inDouble) {
        inSingle = !inSingle;
        current.write(char);
      } else if (char == '"' && !inSingle) {
        inDouble = !inDouble;
        current.write(char);
      } else if (char.trim().isEmpty && !inSingle && !inDouble) {
        if (current.isNotEmpty) {
          tokens.add(current.toString());
          current.clear();
        }
      } else {
        current.write(char);
      }
    }
    if (current.isNotEmpty) {
      tokens.add(current.toString());
    }
    return tokens;
  }

  String _stripOuterQuotes(String value) {
    if (value.length >= 2) {
      final first = value[0];
      final last = value[value.length - 1];
      if ((first == '"' && last == '"') || (first == "'" && last == "'")) {
        return value.substring(1, value.length - 1);
      }
    }
    return value;
  }
}

class _MutableEntry {
  _MutableEntry({required this.alias});

  final String alias;
  String? hostName;
  int? port;
  String? user;
  String? identityFile;
  final List<SshConfigWarning> warnings = <SshConfigWarning>[];

  SshConfigEntry build() {
    return SshConfigEntry(
      alias: alias,
      hostName: (hostName == null || hostName!.isEmpty) ? alias : hostName!,
      port: port ?? 22,
      user: (user == null || user!.isEmpty) ? null : user,
      identityFile: (identityFile == null || identityFile!.isEmpty)
          ? null
          : identityFile,
      warnings: List<SshConfigWarning>.unmodifiable(warnings),
    );
  }
}
