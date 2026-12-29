import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_output_buffer.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_session_state.dart';

void main() {
  test('clamps maxLines to approved 1,000..25,000 range', () {
    expect(TerminalOutputBuffer(maxLines: 10).maxLines, 1000);
    expect(
      TerminalOutputBuffer(maxLines: 50000).maxLines,
      TerminalSessionState.maxScrollbackLinesLimit,
    );
    expect(
      TerminalOutputBuffer().maxLines,
      TerminalSessionState.defaultMaxScrollbackLines,
    );
  });

  test('evicts oldest lines and retains newest when exceeding cap', () {
    final buffer = TerminalOutputBuffer(maxLines: 1000);
    for (var i = 1; i <= 1050; i++) {
      buffer.append('line-$i\n');
    }

    expect(buffer.lineCount, 1000);
    expect(buffer.droppedLineCount, 50);
    expect(buffer.lines.first, 'line-51');
    expect(buffer.lines.last, 'line-1050');

    buffer.clear();
    expect(buffer.lineCount, 0);
    expect(buffer.droppedLineCount, 0);
  });
}
