/// Special terminal toolbar keys emitted as VT100/ANSI escape sequences.
enum TerminalToolbarKey { esc, tab, arrowUp, arrowDown, arrowLeft, arrowRight }

/// Encodes toolbar keys, armed Ctrl/Alt modifiers, and command submissions into
/// terminal PTY byte/string payloads.
class TerminalInputEncoder {
  const TerminalInputEncoder();

  String encodeToolbarKey(TerminalToolbarKey key) {
    return switch (key) {
      TerminalToolbarKey.esc => '\x1b',
      TerminalToolbarKey.tab => '\t',
      TerminalToolbarKey.arrowUp => '\x1b[A',
      TerminalToolbarKey.arrowDown => '\x1b[B',
      TerminalToolbarKey.arrowLeft => '\x1b[D',
      TerminalToolbarKey.arrowRight => '\x1b[C',
    };
  }

  /// Applies armed `Ctrl` and/or `Alt` modifiers to the next keypress payload.
  ///
  /// When a modifier is armed and [input] is non-empty, both returned reset
  /// flags instruct the caller to disarm the toggle after this keypress.
  ({String payload, bool resetCtrl, bool resetAlt}) encodeWithModifiers(
    String input, {
    required bool ctrlArmed,
    required bool altArmed,
  }) {
    if (input.isEmpty) {
      return (payload: '', resetCtrl: false, resetAlt: false);
    }

    var payload = input;
    if (ctrlArmed) {
      final first = payload.codeUnitAt(0);
      final rest = payload.length > 1 ? payload.substring(1) : '';
      final ctrlChar = _applyCtrlToCodeUnit(first);
      payload = ctrlChar == null ? payload : '$ctrlChar$rest';
    }
    if (altArmed) {
      payload = '\x1b$payload';
    }
    return (payload: payload, resetCtrl: ctrlArmed, resetAlt: altArmed);
  }

  /// Encodes a command submitted from the persistent multiline Command Input.
  String encodeCommandSubmission(String command) {
    final normalized = command.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    return '$normalized\r';
  }

  /// Safely POSIX single-quote escapes a remote directory path for `cd`.
  String encodeCdCommand(String remotePath) {
    final trimmed = remotePath.trim();
    if (trimmed.isEmpty) {
      return '';
    }
    final escaped = trimmed.replaceAll("'", r"'\''");
    return "cd '$escaped'\r";
  }

  String? _applyCtrlToCodeUnit(int codeUnit) {
    // ASCII uppercase A-Z (65..90) or lowercase a-z (97..122).
    if (codeUnit >= 65 && codeUnit <= 90) {
      return String.fromCharCode(codeUnit - 64);
    }
    if (codeUnit >= 97 && codeUnit <= 122) {
      return String.fromCharCode(codeUnit - 96);
    }
    return switch (codeUnit) {
      91 => '\x1b', // [
      92 => '\x1c', // \
      93 => '\x1d', // ]
      94 => '\x1e', // ^
      95 => '\x1f', // _
      32 || 64 => '\x00', // Space or @
      _ => null,
    };
  }
}
