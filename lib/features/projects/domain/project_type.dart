/// Supported Project types for configuration and built-in templates.
///
/// Persisted exclusively by explicit stable string [value] — never `.index`.
enum ProjectType {
  laravel('laravel'),
  node('node'),
  flutter('flutter'),
  custom('custom');

  const ProjectType(this.value);

  final String value;

  static ProjectType fromValue(String value) {
    return ProjectType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => throw FormatException('Unknown ProjectType: $value'),
    );
  }
}
