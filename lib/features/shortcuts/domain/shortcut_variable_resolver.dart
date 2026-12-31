import '../../projects/domain/shortcut_insertion_contract.dart';

/// Context used to resolve built-in Shortcut variables for the active tab.
class ShortcutVariableContext {
  const ShortcutVariableContext({
    required this.projectPath,
    required this.projectName,
    required this.serverHost,
  });

  final String projectPath;
  final String projectName;
  final String serverHost;
}

/// Pure-Dart validator and variable resolver for Global and Project Shortcuts
/// (`Product Requirements §4.1–4.3`).
///
/// Guarantees:
/// - Each Shortcut represents a single command (no multi-line scripts).
/// - Built-in placeholders `{project_path}`, `{project_name}`, and
///   `{server_host}` resolve against the active Project/Server context.
/// - Any other `{name}` placeholder is extracted as a custom variable.
/// - [resolve] always returns a [ShortcutInsertionRequest] with
///   `autoExecute: false`.
class ShortcutVariableResolver {
  const ShortcutVariableResolver._();

  static const Set<String> builtInVariables = <String>{
    'project_path',
    'project_name',
    'server_host',
  };

  static final RegExp _placeholderPattern = RegExp(r'\{([a-zA-Z0-9_]+)\}');

  /// Returns ordered unique custom placeholder names (excluding built-ins).
  static List<String> extractCustomVariables(String command) {
    final seen = <String>{};
    final result = <String>[];
    for (final match in _placeholderPattern.allMatches(command)) {
      final name = match.group(1)!;
      if (!builtInVariables.contains(name) && seen.add(name)) {
        result.add(name);
      }
    }
    return List<String>.unmodifiable(result);
  }

  /// Validates that [command] is non-empty and represents a single command.
  ///
  /// Returns an error message code when invalid, or `null` when valid.
  static String? validateSingleCommand(String command) {
    final trimmed = command.trim();
    if (trimmed.isEmpty) {
      return 'empty';
    }
    if (trimmed.contains('\n') || trimmed.contains('\r')) {
      return 'multiline';
    }
    return null;
  }

  /// Validates a user-supplied value for a custom variable placeholder.
  static String? validateCustomValue(String name, String value) {
    if (value.trim().isEmpty) {
      return 'empty';
    }
    if (value.contains('\n') || value.contains('\r')) {
      return 'newline';
    }
    return null;
  }

  /// Resolves built-in and custom placeholders and returns an insert-only
  /// [ShortcutInsertionRequest] (`autoExecute: false`).
  static ShortcutInsertionRequest resolve({
    required String command,
    required ShortcutVariableContext context,
    Map<String, String> customValues = const <String, String>{},
  }) {
    final resolved = command.replaceAllMapped(_placeholderPattern, (match) {
      final name = match.group(1)!;
      switch (name) {
        case 'project_path':
          return context.projectPath;
        case 'project_name':
          return context.projectName;
        case 'server_host':
          return context.serverHost;
        default:
          return customValues[name] ?? match.group(0)!;
      }
    });
    return ShortcutInsertionRequest(command: resolved, autoExecute: false);
  }
}
