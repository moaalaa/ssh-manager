import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_output_search.dart';

void main() {
  test('indexes multiple matches across retained lines accurately', () {
    const lines = <String>[
      'INFO starting server',
      'ERROR failed to connect',
      'error retrying and ERROR again',
    ];
    final ci = TerminalOutputSearchIndex.search(lines, 'error');
    expect(ci, hasLength(3));
    expect(ci[0].lineIndex, 1);
    expect(ci[0].startColumn, 0);
    expect(ci[0].endColumn, 5);
    expect(ci[1].lineIndex, 2);
    expect(ci[2].lineIndex, 2);
    expect(ci[2].startColumn, 19);

    final cs = TerminalOutputSearchIndex.search(
      lines,
      'ERROR',
      caseSensitive: true,
    );
    expect(cs, hasLength(2));
  });

  test('returns empty for empty query or empty output', () {
    expect(TerminalOutputSearchIndex.search(const ['abc'], ''), isEmpty);
    expect(TerminalOutputSearchIndex.search(const [], 'abc'), isEmpty);
  });
}
