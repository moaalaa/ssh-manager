import '../../projects/domain/project_type.dart';

/// Source kind of an autocomplete suggestion (`Product Requirements §5.9`).
enum AutocompleteSuggestionKind { command, path, shortcut, history }

/// Immutable autocomplete suggestion. Selecting it inserts/completes text
/// in Command Input and NEVER executes automatically.
class AutocompleteSuggestion {
  const AutocompleteSuggestion({
    required this.kind,
    required this.label,
    required this.insertText,
    this.replaceActiveToken = true,
  });

  final AutocompleteSuggestionKind kind;
  final String label;
  final String insertText;
  final bool replaceActiveToken;
}

/// Pure-Dart command, path, shortcut, and history autocomplete engine.
class TerminalAutocompleteEngine {
  const TerminalAutocompleteEngine._();

  static const List<String> _commonCommands = <String>[
    'ls -la',
    'cd ',
    'pwd',
    'cat ',
    'tail -f ',
    'grep -rn ',
    'find . -name ',
    'git status',
    'git pull',
    'git log -n 10 --oneline',
    'git diff',
    'ps aux',
    'df -h',
    'free -m',
    'htop',
    'vim ',
    'nano ',
    'systemctl status ',
    'docker ps',
    'docker logs -f ',
  ];

  static const Map<ProjectType, List<String>> _projectCommands =
      <ProjectType, List<String>>{
        ProjectType.laravel: <String>[
          'php artisan ',
          'php artisan migrate',
          'php artisan queue:work',
          'php artisan optimize:clear',
          'php artisan tinker',
          'composer install',
          'composer dump-autoload',
        ],
        ProjectType.node: <String>[
          'npm install',
          'npm run build',
          'npm run dev',
          'npm run start',
          'npm test',
          'pm2 list',
          'pm2 logs',
        ],
        ProjectType.flutter: <String>[
          'flutter pub get',
          'flutter test',
          'flutter analyze',
          'flutter build apk --release',
          'dart format .',
        ],
        ProjectType.custom: <String>[],
      };

  static final RegExp _pathTokenPattern = RegExp(r'(?:^|[\s=:])(/[\w.\-/]+)');

  /// Generates up to [maxSuggestions] relevant insert-only suggestions for
  /// [currentText] at [cursorOffset].
  static List<AutocompleteSuggestion> suggest({
    required String currentText,
    required int cursorOffset,
    required ProjectType projectType,
    required String currentPath,
    required String projectPath,
    List<String> recentOutputLines = const <String>[],
    List<String> shortcutCommands = const <String>[],
    List<String> historyCommands = const <String>[],
    int maxSuggestions = 8,
  }) {
    final safeCursor = cursorOffset.clamp(0, currentText.length);
    final prefixBeforeCursor = currentText.substring(0, safeCursor);
    final trimmed = prefixBeforeCursor.trimLeft();
    if (trimmed.isEmpty) {
      return const <AutocompleteSuggestion>[];
    }

    final tokenRange = _activeTokenRange(prefixBeforeCursor);
    final activeToken = prefixBeforeCursor.substring(
      tokenRange.start,
      tokenRange.end,
    );
    final lowerFull = trimmed.toLowerCase();
    final lowerToken = activeToken.toLowerCase();
    final isPathMode =
        activeToken.startsWith('/') ||
        activeToken.startsWith('./') ||
        activeToken.startsWith('../') ||
        activeToken.startsWith('~/');

    final seen = <String>{};
    final results = <AutocompleteSuggestion>[];

    void addSuggestion(AutocompleteSuggestion suggestion) {
      if (results.length >= maxSuggestions) {
        return;
      }
      if (suggestion.insertText == currentText) {
        return;
      }
      final key = '${suggestion.kind.name}:${suggestion.insertText}';
      if (seen.add(key)) {
        results.add(suggestion);
      }
    }

    if (isPathMode) {
      final pathCandidates = <String>{
        if (currentPath.trim().isNotEmpty) currentPath.trim(),
        if (projectPath.trim().isNotEmpty) projectPath.trim(),
      };
      for (final line in recentOutputLines.reversed) {
        for (final match in _pathTokenPattern.allMatches(line)) {
          final candidate = match.group(1);
          if (candidate != null && candidate.length > 1) {
            pathCandidates.add(candidate);
          }
          if (pathCandidates.length > 40) {
            break;
          }
        }
        if (pathCandidates.length > 40) {
          break;
        }
      }
      for (final path in pathCandidates) {
        if (path.toLowerCase().startsWith(lowerToken) && path != activeToken) {
          addSuggestion(
            AutocompleteSuggestion(
              kind: AutocompleteSuggestionKind.path,
              label: path,
              insertText: path,
              replaceActiveToken: true,
            ),
          );
        }
      }
      return results;
    }

    for (final cmd in historyCommands) {
      if (cmd.toLowerCase().startsWith(lowerFull)) {
        addSuggestion(
          AutocompleteSuggestion(
            kind: AutocompleteSuggestionKind.history,
            label: cmd,
            insertText: cmd,
            replaceActiveToken: false,
          ),
        );
      }
    }

    for (final cmd in shortcutCommands) {
      if (cmd.toLowerCase().contains(lowerFull)) {
        addSuggestion(
          AutocompleteSuggestion(
            kind: AutocompleteSuggestionKind.shortcut,
            label: cmd,
            insertText: cmd,
            replaceActiveToken: false,
          ),
        );
      }
    }

    final commandCandidates = <String>[
      ...?_projectCommands[projectType],
      ..._commonCommands,
    ];
    for (final cmd in commandCandidates) {
      if (cmd.toLowerCase().startsWith(lowerFull)) {
        addSuggestion(
          AutocompleteSuggestion(
            kind: AutocompleteSuggestionKind.command,
            label: cmd.trimRight(),
            insertText: cmd,
            replaceActiveToken: false,
          ),
        );
      }
    }

    return results;
  }

  /// Applies [suggestion] into [currentText] at [cursorOffset] without
  /// executing the command.
  static ({String text, int cursorOffset}) applySuggestion({
    required String currentText,
    required int cursorOffset,
    required AutocompleteSuggestion suggestion,
  }) {
    final safeCursor = cursorOffset.clamp(0, currentText.length);
    final before = currentText.substring(0, safeCursor);
    final after = currentText.substring(safeCursor);

    if (suggestion.replaceActiveToken) {
      final range = _activeTokenRange(before);
      final updatedBefore = before.substring(0, range.start);
      final next = '$updatedBefore${suggestion.insertText}$after';
      return (
        text: next,
        cursorOffset: updatedBefore.length + suggestion.insertText.length,
      );
    }

    final next = '${suggestion.insertText}$after';
    return (text: next, cursorOffset: suggestion.insertText.length);
  }

  static ({int start, int end}) _activeTokenRange(String textBeforeCursor) {
    var start = textBeforeCursor.length;
    while (start > 0 && !RegExp(r'\s').hasMatch(textBeforeCursor[start - 1])) {
      start--;
    }
    return (start: start, end: textBeforeCursor.length);
  }
}
