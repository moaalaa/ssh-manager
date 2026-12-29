import 'package:drift/drift.dart';

import 'app_database.dart' hide AppLockConfig;
import 'models/app_lock_config.dart';
import 'models/app_lock_timeout.dart';

abstract interface class AppLockConfigRepository {
  Future<AppLockConfig?> load();

  Future<void> save(AppLockConfig config);
}

class DriftAppLockConfigRepository implements AppLockConfigRepository {
  DriftAppLockConfigRepository(this._database);

  static const int _singletonId = 1;

  final AppDatabase _database;

  @override
  Future<AppLockConfig?> load() async {
    final row = await (_database.select(
      _database.appLockConfigs,
    )..where((tbl) => tbl.id.equals(_singletonId))).getSingleOrNull();
    if (row == null) {
      return null;
    }
    return AppLockConfig(
      isConfigured: row.isConfigured,
      biometricEnabled: row.biometricEnabled,
      timeout: AppLockTimeout.fromValue(row.timeoutValue),
      failedAttempts: row.failedAttempts,
      lockoutUntil: row.lockoutUntilEpochMs == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(
              row.lockoutUntilEpochMs!,
              isUtc: true,
            ),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        row.updatedAtEpochMs,
        isUtc: true,
      ),
    );
  }

  @override
  Future<void> save(AppLockConfig config) async {
    await _database
        .into(_database.appLockConfigs)
        .insertOnConflictUpdate(
          AppLockConfigsCompanion.insert(
            id: const Value<int>(_singletonId),
            isConfigured: Value<bool>(config.isConfigured),
            biometricEnabled: Value<bool>(config.biometricEnabled),
            timeoutValue: config.timeout.value,
            failedAttempts: Value<int>(config.failedAttempts),
            lockoutUntilEpochMs: Value<int?>(
              config.lockoutUntil?.toUtc().millisecondsSinceEpoch,
            ),
            updatedAtEpochMs: config.updatedAt.toUtc().millisecondsSinceEpoch,
          ),
        );
  }
}
