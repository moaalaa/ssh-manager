import 'dart:collection';

import 'terminal_session_state.dart';

/// Bounded, memory-only scrollback buffer (`ADR-0011` / `SSHM-10`).
///
/// Retains the newest lines and discards the oldest lines when [maxLines] is
/// exceeded. Output is NEVER persisted to device storage.
class TerminalOutputBuffer {
  TerminalOutputBuffer({
    int maxLines = TerminalSessionState.defaultMaxScrollbackLines,
  }) : maxLines = maxLines.clamp(
         TerminalSessionState.minScrollbackLines,
         TerminalSessionState.maxScrollbackLinesLimit,
       );

  final int maxLines;
  final Queue<String> _lines = Queue<String>();
  final StringBuffer _partial = StringBuffer();
  int _droppedLineCount = 0;

  int get lineCount => _lines.length + (_partial.isEmpty ? 0 : 1);

  int get droppedLineCount => _droppedLineCount;

  List<String> get lines {
    final result = _lines.toList(growable: true);
    if (_partial.isNotEmpty) {
      result.add(_partial.toString());
    }
    return List<String>.unmodifiable(result);
  }

  void append(String chunk) {
    if (chunk.isEmpty) {
      return;
    }
    final normalized = chunk.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    for (var i = 0; i < normalized.length; i++) {
      final char = normalized[i];
      if (char == '\n') {
        _pushLine(_partial.toString());
        _partial.clear();
      } else {
        _partial.write(char);
      }
    }
    // Enforce cap even when partial line exists.
    while (_lines.length + (_partial.isEmpty ? 0 : 1) > maxLines &&
        _lines.isNotEmpty) {
      _lines.removeFirst();
      _droppedLineCount++;
    }
  }

  void clear() {
    _lines.clear();
    _partial.clear();
    _droppedLineCount = 0;
  }

  void _pushLine(String line) {
    _lines.addLast(line);
    while (_lines.length > maxLines) {
      _lines.removeFirst();
      _droppedLineCount++;
    }
  }
}
