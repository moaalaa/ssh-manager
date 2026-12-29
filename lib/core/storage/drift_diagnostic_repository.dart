import 'package:drift/drift.dart';

import '../logging/redacting_logger.dart';
import '../time/clock.dart';
import 'app_database.dart' hide DiagnosticEntry;

/// Drift-backed [DiagnosticRepository] that unconditionally runs
/// [SecretRedactor.redact] before persisting any message or category.
class DriftDiagnosticRepository implements DiagnosticRepository {
  DriftDiagnosticRepository({
    required this._database,
    required this._redactor,
    required this._clock,
  });

  final AppDatabase _database;
  final SecretRedactor _redactor;
  final Clock _clock;
  int _sequence = 0;

  @override
  Future<void> record({
    required LogLevel level,
    required String category,
    required String message,
  }) async {
    final now = _clock.now().toUtc();
    final id = '${now.microsecondsSinceEpoch}-${_sequence++}';
    final safeCategory = _redactor.redact(category);
    final safeMessage = _redactor.redact(message);

    await _database
        .into(_database.diagnosticEntries)
        .insert(
          DiagnosticEntriesCompanion.insert(
            id: id,
            levelValue: level.value,
            category: safeCategory,
            message: safeMessage,
            createdAtEpochMs: now.millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<List<DiagnosticEntry>> listRecent({int limit = 100}) async {
    final rows =
        await (_database.select(_database.diagnosticEntries)
              ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAtEpochMs)])
              ..limit(limit))
            .get();
    return rows
        .map(
          (row) => DiagnosticEntry(
            id: row.id,
            level: LogLevel.fromValue(row.levelValue),
            category: row.category,
            message: row.message,
            createdAt: DateTime.fromMillisecondsSinceEpoch(
              row.createdAtEpochMs,
              isUtc: true,
            ),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<void> clear() async {
    await _database.delete(_database.diagnosticEntries).go();
  }
}
