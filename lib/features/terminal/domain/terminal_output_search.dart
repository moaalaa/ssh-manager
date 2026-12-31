/// A single match within a tab's currently retained in-memory output.
class TerminalSearchHit {
  const TerminalSearchHit({
    required this.lineIndex,
    required this.startColumn,
    required this.endColumn,
    required this.matchedText,
  });

  final int lineIndex;
  final int startColumn;
  final int endColumn;
  final String matchedText;
}

/// Pure-Dart search index operating strictly over a tab's currently retained
/// in-memory output lines (`Product Requirements §5.11`).
class TerminalOutputSearchIndex {
  const TerminalOutputSearchIndex._();

  static List<TerminalSearchHit> search(
    List<String> lines,
    String query, {
    bool caseSensitive = false,
    int maxResults = 500,
  }) {
    if (query.isEmpty || maxResults <= 0 || lines.isEmpty) {
      return const <TerminalSearchHit>[];
    }

    final pattern = RegExp(RegExp.escape(query), caseSensitive: caseSensitive);
    final hits = <TerminalSearchHit>[];
    for (var i = 0; i < lines.length && hits.length < maxResults; i++) {
      final line = lines[i];
      for (final match in pattern.allMatches(line)) {
        hits.add(
          TerminalSearchHit(
            lineIndex: i,
            startColumn: match.start,
            endColumn: match.end,
            matchedText: line.substring(match.start, match.end),
          ),
        );
        if (hits.length >= maxResults) {
          break;
        }
      }
    }
    return List<TerminalSearchHit>.unmodifiable(hits);
  }
}
