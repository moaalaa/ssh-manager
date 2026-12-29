// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AppLockConfigsTable extends AppLockConfigs
    with TableInfo<$AppLockConfigsTable, AppLockConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppLockConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isConfiguredMeta = const VerificationMeta(
    'isConfigured',
  );
  @override
  late final GeneratedColumn<bool> isConfigured = GeneratedColumn<bool>(
    'is_configured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_configured" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _biometricEnabledMeta = const VerificationMeta(
    'biometricEnabled',
  );
  @override
  late final GeneratedColumn<bool> biometricEnabled = GeneratedColumn<bool>(
    'biometric_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometric_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _timeoutValueMeta = const VerificationMeta(
    'timeoutValue',
  );
  @override
  late final GeneratedColumn<String> timeoutValue = GeneratedColumn<String>(
    'timeout_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _failedAttemptsMeta = const VerificationMeta(
    'failedAttempts',
  );
  @override
  late final GeneratedColumn<int> failedAttempts = GeneratedColumn<int>(
    'failed_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lockoutUntilEpochMsMeta =
      const VerificationMeta('lockoutUntilEpochMs');
  @override
  late final GeneratedColumn<int> lockoutUntilEpochMs = GeneratedColumn<int>(
    'lockout_until_epoch_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtEpochMsMeta = const VerificationMeta(
    'updatedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtEpochMs = GeneratedColumn<int>(
    'updated_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    isConfigured,
    biometricEnabled,
    timeoutValue,
    failedAttempts,
    lockoutUntilEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_lock_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppLockConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('is_configured')) {
      context.handle(
        _isConfiguredMeta,
        isConfigured.isAcceptableOrUnknown(
          data['is_configured']!,
          _isConfiguredMeta,
        ),
      );
    }
    if (data.containsKey('biometric_enabled')) {
      context.handle(
        _biometricEnabledMeta,
        biometricEnabled.isAcceptableOrUnknown(
          data['biometric_enabled']!,
          _biometricEnabledMeta,
        ),
      );
    }
    if (data.containsKey('timeout_value')) {
      context.handle(
        _timeoutValueMeta,
        timeoutValue.isAcceptableOrUnknown(
          data['timeout_value']!,
          _timeoutValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timeoutValueMeta);
    }
    if (data.containsKey('failed_attempts')) {
      context.handle(
        _failedAttemptsMeta,
        failedAttempts.isAcceptableOrUnknown(
          data['failed_attempts']!,
          _failedAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('lockout_until_epoch_ms')) {
      context.handle(
        _lockoutUntilEpochMsMeta,
        lockoutUntilEpochMs.isAcceptableOrUnknown(
          data['lockout_until_epoch_ms']!,
          _lockoutUntilEpochMsMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_epoch_ms')) {
      context.handle(
        _updatedAtEpochMsMeta,
        updatedAtEpochMs.isAcceptableOrUnknown(
          data['updated_at_epoch_ms']!,
          _updatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppLockConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppLockConfig(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      isConfigured: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_configured'],
      )!,
      biometricEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_enabled'],
      )!,
      timeoutValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeout_value'],
      )!,
      failedAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}failed_attempts'],
      )!,
      lockoutUntilEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lockout_until_epoch_ms'],
      ),
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_epoch_ms'],
      )!,
    );
  }

  @override
  $AppLockConfigsTable createAlias(String alias) {
    return $AppLockConfigsTable(attachedDatabase, alias);
  }
}

class AppLockConfig extends DataClass implements Insertable<AppLockConfig> {
  final int id;
  final bool isConfigured;
  final bool biometricEnabled;
  final String timeoutValue;
  final int failedAttempts;
  final int? lockoutUntilEpochMs;
  final int updatedAtEpochMs;
  const AppLockConfig({
    required this.id,
    required this.isConfigured,
    required this.biometricEnabled,
    required this.timeoutValue,
    required this.failedAttempts,
    this.lockoutUntilEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['is_configured'] = Variable<bool>(isConfigured);
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    map['timeout_value'] = Variable<String>(timeoutValue);
    map['failed_attempts'] = Variable<int>(failedAttempts);
    if (!nullToAbsent || lockoutUntilEpochMs != null) {
      map['lockout_until_epoch_ms'] = Variable<int>(lockoutUntilEpochMs);
    }
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  AppLockConfigsCompanion toCompanion(bool nullToAbsent) {
    return AppLockConfigsCompanion(
      id: Value(id),
      isConfigured: Value(isConfigured),
      biometricEnabled: Value(biometricEnabled),
      timeoutValue: Value(timeoutValue),
      failedAttempts: Value(failedAttempts),
      lockoutUntilEpochMs: lockoutUntilEpochMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lockoutUntilEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory AppLockConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppLockConfig(
      id: serializer.fromJson<int>(json['id']),
      isConfigured: serializer.fromJson<bool>(json['isConfigured']),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
      timeoutValue: serializer.fromJson<String>(json['timeoutValue']),
      failedAttempts: serializer.fromJson<int>(json['failedAttempts']),
      lockoutUntilEpochMs: serializer.fromJson<int?>(
        json['lockoutUntilEpochMs'],
      ),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'isConfigured': serializer.toJson<bool>(isConfigured),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
      'timeoutValue': serializer.toJson<String>(timeoutValue),
      'failedAttempts': serializer.toJson<int>(failedAttempts),
      'lockoutUntilEpochMs': serializer.toJson<int?>(lockoutUntilEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  AppLockConfig copyWith({
    int? id,
    bool? isConfigured,
    bool? biometricEnabled,
    String? timeoutValue,
    int? failedAttempts,
    Value<int?> lockoutUntilEpochMs = const Value.absent(),
    int? updatedAtEpochMs,
  }) => AppLockConfig(
    id: id ?? this.id,
    isConfigured: isConfigured ?? this.isConfigured,
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    timeoutValue: timeoutValue ?? this.timeoutValue,
    failedAttempts: failedAttempts ?? this.failedAttempts,
    lockoutUntilEpochMs: lockoutUntilEpochMs.present
        ? lockoutUntilEpochMs.value
        : this.lockoutUntilEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  AppLockConfig copyWithCompanion(AppLockConfigsCompanion data) {
    return AppLockConfig(
      id: data.id.present ? data.id.value : this.id,
      isConfigured: data.isConfigured.present
          ? data.isConfigured.value
          : this.isConfigured,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
      timeoutValue: data.timeoutValue.present
          ? data.timeoutValue.value
          : this.timeoutValue,
      failedAttempts: data.failedAttempts.present
          ? data.failedAttempts.value
          : this.failedAttempts,
      lockoutUntilEpochMs: data.lockoutUntilEpochMs.present
          ? data.lockoutUntilEpochMs.value
          : this.lockoutUntilEpochMs,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppLockConfig(')
          ..write('id: $id, ')
          ..write('isConfigured: $isConfigured, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('timeoutValue: $timeoutValue, ')
          ..write('failedAttempts: $failedAttempts, ')
          ..write('lockoutUntilEpochMs: $lockoutUntilEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    isConfigured,
    biometricEnabled,
    timeoutValue,
    failedAttempts,
    lockoutUntilEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppLockConfig &&
          other.id == this.id &&
          other.isConfigured == this.isConfigured &&
          other.biometricEnabled == this.biometricEnabled &&
          other.timeoutValue == this.timeoutValue &&
          other.failedAttempts == this.failedAttempts &&
          other.lockoutUntilEpochMs == this.lockoutUntilEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class AppLockConfigsCompanion extends UpdateCompanion<AppLockConfig> {
  final Value<int> id;
  final Value<bool> isConfigured;
  final Value<bool> biometricEnabled;
  final Value<String> timeoutValue;
  final Value<int> failedAttempts;
  final Value<int?> lockoutUntilEpochMs;
  final Value<int> updatedAtEpochMs;
  const AppLockConfigsCompanion({
    this.id = const Value.absent(),
    this.isConfigured = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.timeoutValue = const Value.absent(),
    this.failedAttempts = const Value.absent(),
    this.lockoutUntilEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
  });
  AppLockConfigsCompanion.insert({
    this.id = const Value.absent(),
    this.isConfigured = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    required String timeoutValue,
    this.failedAttempts = const Value.absent(),
    this.lockoutUntilEpochMs = const Value.absent(),
    required int updatedAtEpochMs,
  }) : timeoutValue = Value(timeoutValue),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<AppLockConfig> custom({
    Expression<int>? id,
    Expression<bool>? isConfigured,
    Expression<bool>? biometricEnabled,
    Expression<String>? timeoutValue,
    Expression<int>? failedAttempts,
    Expression<int>? lockoutUntilEpochMs,
    Expression<int>? updatedAtEpochMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isConfigured != null) 'is_configured': isConfigured,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
      if (timeoutValue != null) 'timeout_value': timeoutValue,
      if (failedAttempts != null) 'failed_attempts': failedAttempts,
      if (lockoutUntilEpochMs != null)
        'lockout_until_epoch_ms': lockoutUntilEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
    });
  }

  AppLockConfigsCompanion copyWith({
    Value<int>? id,
    Value<bool>? isConfigured,
    Value<bool>? biometricEnabled,
    Value<String>? timeoutValue,
    Value<int>? failedAttempts,
    Value<int?>? lockoutUntilEpochMs,
    Value<int>? updatedAtEpochMs,
  }) {
    return AppLockConfigsCompanion(
      id: id ?? this.id,
      isConfigured: isConfigured ?? this.isConfigured,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      timeoutValue: timeoutValue ?? this.timeoutValue,
      failedAttempts: failedAttempts ?? this.failedAttempts,
      lockoutUntilEpochMs: lockoutUntilEpochMs ?? this.lockoutUntilEpochMs,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (isConfigured.present) {
      map['is_configured'] = Variable<bool>(isConfigured.value);
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    if (timeoutValue.present) {
      map['timeout_value'] = Variable<String>(timeoutValue.value);
    }
    if (failedAttempts.present) {
      map['failed_attempts'] = Variable<int>(failedAttempts.value);
    }
    if (lockoutUntilEpochMs.present) {
      map['lockout_until_epoch_ms'] = Variable<int>(lockoutUntilEpochMs.value);
    }
    if (updatedAtEpochMs.present) {
      map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppLockConfigsCompanion(')
          ..write('id: $id, ')
          ..write('isConfigured: $isConfigured, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('timeoutValue: $timeoutValue, ')
          ..write('failedAttempts: $failedAttempts, ')
          ..write('lockoutUntilEpochMs: $lockoutUntilEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }
}

class $SshKeyMetadataEntriesTable extends SshKeyMetadataEntries
    with TableInfo<$SshKeyMetadataEntriesTable, SshKeyMetadataEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SshKeyMetadataEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fingerprintMeta = const VerificationMeta(
    'fingerprint',
  );
  @override
  late final GeneratedColumn<String> fingerprint = GeneratedColumn<String>(
    'fingerprint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyTypeValueMeta = const VerificationMeta(
    'keyTypeValue',
  );
  @override
  late final GeneratedColumn<String> keyTypeValue = GeneratedColumn<String>(
    'key_type_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasPassphraseMeta = const VerificationMeta(
    'hasPassphrase',
  );
  @override
  late final GeneratedColumn<bool> hasPassphrase = GeneratedColumn<bool>(
    'has_passphrase',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_passphrase" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _passphraseSavedMeta = const VerificationMeta(
    'passphraseSaved',
  );
  @override
  late final GeneratedColumn<bool> passphraseSaved = GeneratedColumn<bool>(
    'passphrase_saved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("passphrase_saved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _storageModeValueMeta = const VerificationMeta(
    'storageModeValue',
  );
  @override
  late final GeneratedColumn<String> storageModeValue = GeneratedColumn<String>(
    'storage_mode_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtEpochMsMeta = const VerificationMeta(
    'createdAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> createdAtEpochMs = GeneratedColumn<int>(
    'created_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtEpochMsMeta = const VerificationMeta(
    'updatedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtEpochMs = GeneratedColumn<int>(
    'updated_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    fingerprint,
    keyTypeValue,
    hasPassphrase,
    passphraseSaved,
    storageModeValue,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ssh_key_metadata_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SshKeyMetadataEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('fingerprint')) {
      context.handle(
        _fingerprintMeta,
        fingerprint.isAcceptableOrUnknown(
          data['fingerprint']!,
          _fingerprintMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fingerprintMeta);
    }
    if (data.containsKey('key_type_value')) {
      context.handle(
        _keyTypeValueMeta,
        keyTypeValue.isAcceptableOrUnknown(
          data['key_type_value']!,
          _keyTypeValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_keyTypeValueMeta);
    }
    if (data.containsKey('has_passphrase')) {
      context.handle(
        _hasPassphraseMeta,
        hasPassphrase.isAcceptableOrUnknown(
          data['has_passphrase']!,
          _hasPassphraseMeta,
        ),
      );
    }
    if (data.containsKey('passphrase_saved')) {
      context.handle(
        _passphraseSavedMeta,
        passphraseSaved.isAcceptableOrUnknown(
          data['passphrase_saved']!,
          _passphraseSavedMeta,
        ),
      );
    }
    if (data.containsKey('storage_mode_value')) {
      context.handle(
        _storageModeValueMeta,
        storageModeValue.isAcceptableOrUnknown(
          data['storage_mode_value']!,
          _storageModeValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_storageModeValueMeta);
    }
    if (data.containsKey('created_at_epoch_ms')) {
      context.handle(
        _createdAtEpochMsMeta,
        createdAtEpochMs.isAcceptableOrUnknown(
          data['created_at_epoch_ms']!,
          _createdAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtEpochMsMeta);
    }
    if (data.containsKey('updated_at_epoch_ms')) {
      context.handle(
        _updatedAtEpochMsMeta,
        updatedAtEpochMs.isAcceptableOrUnknown(
          data['updated_at_epoch_ms']!,
          _updatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SshKeyMetadataEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SshKeyMetadataEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      fingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fingerprint'],
      )!,
      keyTypeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_type_value'],
      )!,
      hasPassphrase: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_passphrase'],
      )!,
      passphraseSaved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}passphrase_saved'],
      )!,
      storageModeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_mode_value'],
      )!,
      createdAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch_ms'],
      )!,
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_epoch_ms'],
      )!,
    );
  }

  @override
  $SshKeyMetadataEntriesTable createAlias(String alias) {
    return $SshKeyMetadataEntriesTable(attachedDatabase, alias);
  }
}

class SshKeyMetadataEntry extends DataClass
    implements Insertable<SshKeyMetadataEntry> {
  final String id;
  final String name;
  final String fingerprint;
  final String keyTypeValue;
  final bool hasPassphrase;
  final bool passphraseSaved;
  final String storageModeValue;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const SshKeyMetadataEntry({
    required this.id,
    required this.name,
    required this.fingerprint,
    required this.keyTypeValue,
    required this.hasPassphrase,
    required this.passphraseSaved,
    required this.storageModeValue,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['fingerprint'] = Variable<String>(fingerprint);
    map['key_type_value'] = Variable<String>(keyTypeValue);
    map['has_passphrase'] = Variable<bool>(hasPassphrase);
    map['passphrase_saved'] = Variable<bool>(passphraseSaved);
    map['storage_mode_value'] = Variable<String>(storageModeValue);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  SshKeyMetadataEntriesCompanion toCompanion(bool nullToAbsent) {
    return SshKeyMetadataEntriesCompanion(
      id: Value(id),
      name: Value(name),
      fingerprint: Value(fingerprint),
      keyTypeValue: Value(keyTypeValue),
      hasPassphrase: Value(hasPassphrase),
      passphraseSaved: Value(passphraseSaved),
      storageModeValue: Value(storageModeValue),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory SshKeyMetadataEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SshKeyMetadataEntry(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      fingerprint: serializer.fromJson<String>(json['fingerprint']),
      keyTypeValue: serializer.fromJson<String>(json['keyTypeValue']),
      hasPassphrase: serializer.fromJson<bool>(json['hasPassphrase']),
      passphraseSaved: serializer.fromJson<bool>(json['passphraseSaved']),
      storageModeValue: serializer.fromJson<String>(json['storageModeValue']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'fingerprint': serializer.toJson<String>(fingerprint),
      'keyTypeValue': serializer.toJson<String>(keyTypeValue),
      'hasPassphrase': serializer.toJson<bool>(hasPassphrase),
      'passphraseSaved': serializer.toJson<bool>(passphraseSaved),
      'storageModeValue': serializer.toJson<String>(storageModeValue),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  SshKeyMetadataEntry copyWith({
    String? id,
    String? name,
    String? fingerprint,
    String? keyTypeValue,
    bool? hasPassphrase,
    bool? passphraseSaved,
    String? storageModeValue,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => SshKeyMetadataEntry(
    id: id ?? this.id,
    name: name ?? this.name,
    fingerprint: fingerprint ?? this.fingerprint,
    keyTypeValue: keyTypeValue ?? this.keyTypeValue,
    hasPassphrase: hasPassphrase ?? this.hasPassphrase,
    passphraseSaved: passphraseSaved ?? this.passphraseSaved,
    storageModeValue: storageModeValue ?? this.storageModeValue,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  SshKeyMetadataEntry copyWithCompanion(SshKeyMetadataEntriesCompanion data) {
    return SshKeyMetadataEntry(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      fingerprint: data.fingerprint.present
          ? data.fingerprint.value
          : this.fingerprint,
      keyTypeValue: data.keyTypeValue.present
          ? data.keyTypeValue.value
          : this.keyTypeValue,
      hasPassphrase: data.hasPassphrase.present
          ? data.hasPassphrase.value
          : this.hasPassphrase,
      passphraseSaved: data.passphraseSaved.present
          ? data.passphraseSaved.value
          : this.passphraseSaved,
      storageModeValue: data.storageModeValue.present
          ? data.storageModeValue.value
          : this.storageModeValue,
      createdAtEpochMs: data.createdAtEpochMs.present
          ? data.createdAtEpochMs.value
          : this.createdAtEpochMs,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SshKeyMetadataEntry(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('keyTypeValue: $keyTypeValue, ')
          ..write('hasPassphrase: $hasPassphrase, ')
          ..write('passphraseSaved: $passphraseSaved, ')
          ..write('storageModeValue: $storageModeValue, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    fingerprint,
    keyTypeValue,
    hasPassphrase,
    passphraseSaved,
    storageModeValue,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SshKeyMetadataEntry &&
          other.id == this.id &&
          other.name == this.name &&
          other.fingerprint == this.fingerprint &&
          other.keyTypeValue == this.keyTypeValue &&
          other.hasPassphrase == this.hasPassphrase &&
          other.passphraseSaved == this.passphraseSaved &&
          other.storageModeValue == this.storageModeValue &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class SshKeyMetadataEntriesCompanion
    extends UpdateCompanion<SshKeyMetadataEntry> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> fingerprint;
  final Value<String> keyTypeValue;
  final Value<bool> hasPassphrase;
  final Value<bool> passphraseSaved;
  final Value<String> storageModeValue;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const SshKeyMetadataEntriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.fingerprint = const Value.absent(),
    this.keyTypeValue = const Value.absent(),
    this.hasPassphrase = const Value.absent(),
    this.passphraseSaved = const Value.absent(),
    this.storageModeValue = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SshKeyMetadataEntriesCompanion.insert({
    required String id,
    required String name,
    required String fingerprint,
    required String keyTypeValue,
    this.hasPassphrase = const Value.absent(),
    this.passphraseSaved = const Value.absent(),
    required String storageModeValue,
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       fingerprint = Value(fingerprint),
       keyTypeValue = Value(keyTypeValue),
       storageModeValue = Value(storageModeValue),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<SshKeyMetadataEntry> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? fingerprint,
    Expression<String>? keyTypeValue,
    Expression<bool>? hasPassphrase,
    Expression<bool>? passphraseSaved,
    Expression<String>? storageModeValue,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (fingerprint != null) 'fingerprint': fingerprint,
      if (keyTypeValue != null) 'key_type_value': keyTypeValue,
      if (hasPassphrase != null) 'has_passphrase': hasPassphrase,
      if (passphraseSaved != null) 'passphrase_saved': passphraseSaved,
      if (storageModeValue != null) 'storage_mode_value': storageModeValue,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SshKeyMetadataEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? fingerprint,
    Value<String>? keyTypeValue,
    Value<bool>? hasPassphrase,
    Value<bool>? passphraseSaved,
    Value<String>? storageModeValue,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return SshKeyMetadataEntriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      fingerprint: fingerprint ?? this.fingerprint,
      keyTypeValue: keyTypeValue ?? this.keyTypeValue,
      hasPassphrase: hasPassphrase ?? this.hasPassphrase,
      passphraseSaved: passphraseSaved ?? this.passphraseSaved,
      storageModeValue: storageModeValue ?? this.storageModeValue,
      createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (fingerprint.present) {
      map['fingerprint'] = Variable<String>(fingerprint.value);
    }
    if (keyTypeValue.present) {
      map['key_type_value'] = Variable<String>(keyTypeValue.value);
    }
    if (hasPassphrase.present) {
      map['has_passphrase'] = Variable<bool>(hasPassphrase.value);
    }
    if (passphraseSaved.present) {
      map['passphrase_saved'] = Variable<bool>(passphraseSaved.value);
    }
    if (storageModeValue.present) {
      map['storage_mode_value'] = Variable<String>(storageModeValue.value);
    }
    if (createdAtEpochMs.present) {
      map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs.value);
    }
    if (updatedAtEpochMs.present) {
      map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SshKeyMetadataEntriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('keyTypeValue: $keyTypeValue, ')
          ..write('hasPassphrase: $hasPassphrase, ')
          ..write('passphraseSaved: $passphraseSaved, ')
          ..write('storageModeValue: $storageModeValue, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticEntriesTable extends DiagnosticEntries
    with TableInfo<$DiagnosticEntriesTable, DiagnosticEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelValueMeta = const VerificationMeta(
    'levelValue',
  );
  @override
  late final GeneratedColumn<String> levelValue = GeneratedColumn<String>(
    'level_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtEpochMsMeta = const VerificationMeta(
    'createdAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> createdAtEpochMs = GeneratedColumn<int>(
    'created_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    levelValue,
    category,
    message,
    createdAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostic_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiagnosticEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('level_value')) {
      context.handle(
        _levelValueMeta,
        levelValue.isAcceptableOrUnknown(data['level_value']!, _levelValueMeta),
      );
    } else if (isInserting) {
      context.missing(_levelValueMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('created_at_epoch_ms')) {
      context.handle(
        _createdAtEpochMsMeta,
        createdAtEpochMs.isAcceptableOrUnknown(
          data['created_at_epoch_ms']!,
          _createdAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DiagnosticEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      levelValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level_value'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      createdAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch_ms'],
      )!,
    );
  }

  @override
  $DiagnosticEntriesTable createAlias(String alias) {
    return $DiagnosticEntriesTable(attachedDatabase, alias);
  }
}

class DiagnosticEntry extends DataClass implements Insertable<DiagnosticEntry> {
  final String id;
  final String levelValue;
  final String category;
  final String message;
  final int createdAtEpochMs;
  const DiagnosticEntry({
    required this.id,
    required this.levelValue,
    required this.category,
    required this.message,
    required this.createdAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['level_value'] = Variable<String>(levelValue);
    map['category'] = Variable<String>(category);
    map['message'] = Variable<String>(message);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    return map;
  }

  DiagnosticEntriesCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticEntriesCompanion(
      id: Value(id),
      levelValue: Value(levelValue),
      category: Value(category),
      message: Value(message),
      createdAtEpochMs: Value(createdAtEpochMs),
    );
  }

  factory DiagnosticEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticEntry(
      id: serializer.fromJson<String>(json['id']),
      levelValue: serializer.fromJson<String>(json['levelValue']),
      category: serializer.fromJson<String>(json['category']),
      message: serializer.fromJson<String>(json['message']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'levelValue': serializer.toJson<String>(levelValue),
      'category': serializer.toJson<String>(category),
      'message': serializer.toJson<String>(message),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
    };
  }

  DiagnosticEntry copyWith({
    String? id,
    String? levelValue,
    String? category,
    String? message,
    int? createdAtEpochMs,
  }) => DiagnosticEntry(
    id: id ?? this.id,
    levelValue: levelValue ?? this.levelValue,
    category: category ?? this.category,
    message: message ?? this.message,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
  );
  DiagnosticEntry copyWithCompanion(DiagnosticEntriesCompanion data) {
    return DiagnosticEntry(
      id: data.id.present ? data.id.value : this.id,
      levelValue: data.levelValue.present
          ? data.levelValue.value
          : this.levelValue,
      category: data.category.present ? data.category.value : this.category,
      message: data.message.present ? data.message.value : this.message,
      createdAtEpochMs: data.createdAtEpochMs.present
          ? data.createdAtEpochMs.value
          : this.createdAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticEntry(')
          ..write('id: $id, ')
          ..write('levelValue: $levelValue, ')
          ..write('category: $category, ')
          ..write('message: $message, ')
          ..write('createdAtEpochMs: $createdAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, levelValue, category, message, createdAtEpochMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticEntry &&
          other.id == this.id &&
          other.levelValue == this.levelValue &&
          other.category == this.category &&
          other.message == this.message &&
          other.createdAtEpochMs == this.createdAtEpochMs);
}

class DiagnosticEntriesCompanion extends UpdateCompanion<DiagnosticEntry> {
  final Value<String> id;
  final Value<String> levelValue;
  final Value<String> category;
  final Value<String> message;
  final Value<int> createdAtEpochMs;
  final Value<int> rowid;
  const DiagnosticEntriesCompanion({
    this.id = const Value.absent(),
    this.levelValue = const Value.absent(),
    this.category = const Value.absent(),
    this.message = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticEntriesCompanion.insert({
    required String id,
    required String levelValue,
    required String category,
    required String message,
    required int createdAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       levelValue = Value(levelValue),
       category = Value(category),
       message = Value(message),
       createdAtEpochMs = Value(createdAtEpochMs);
  static Insertable<DiagnosticEntry> custom({
    Expression<String>? id,
    Expression<String>? levelValue,
    Expression<String>? category,
    Expression<String>? message,
    Expression<int>? createdAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (levelValue != null) 'level_value': levelValue,
      if (category != null) 'category': category,
      if (message != null) 'message': message,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? levelValue,
    Value<String>? category,
    Value<String>? message,
    Value<int>? createdAtEpochMs,
    Value<int>? rowid,
  }) {
    return DiagnosticEntriesCompanion(
      id: id ?? this.id,
      levelValue: levelValue ?? this.levelValue,
      category: category ?? this.category,
      message: message ?? this.message,
      createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (levelValue.present) {
      map['level_value'] = Variable<String>(levelValue.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (createdAtEpochMs.present) {
      map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticEntriesCompanion(')
          ..write('id: $id, ')
          ..write('levelValue: $levelValue, ')
          ..write('category: $category, ')
          ..write('message: $message, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServerGroupsTable extends ServerGroups
    with TableInfo<$ServerGroupsTable, ServerGroupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServerGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _createdAtEpochMsMeta = const VerificationMeta(
    'createdAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> createdAtEpochMs = GeneratedColumn<int>(
    'created_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtEpochMsMeta = const VerificationMeta(
    'updatedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtEpochMs = GeneratedColumn<int>(
    'updated_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'server_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerGroupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at_epoch_ms')) {
      context.handle(
        _createdAtEpochMsMeta,
        createdAtEpochMs.isAcceptableOrUnknown(
          data['created_at_epoch_ms']!,
          _createdAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtEpochMsMeta);
    }
    if (data.containsKey('updated_at_epoch_ms')) {
      context.handle(
        _updatedAtEpochMsMeta,
        updatedAtEpochMs.isAcceptableOrUnknown(
          data['updated_at_epoch_ms']!,
          _updatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServerGroupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerGroupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch_ms'],
      )!,
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_epoch_ms'],
      )!,
    );
  }

  @override
  $ServerGroupsTable createAlias(String alias) {
    return $ServerGroupsTable(attachedDatabase, alias);
  }
}

class ServerGroupRow extends DataClass implements Insertable<ServerGroupRow> {
  final String id;
  final String name;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const ServerGroupRow({
    required this.id,
    required this.name,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ServerGroupsCompanion toCompanion(bool nullToAbsent) {
    return ServerGroupsCompanion(
      id: Value(id),
      name: Value(name),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ServerGroupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerGroupRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ServerGroupRow copyWith({
    String? id,
    String? name,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => ServerGroupRow(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ServerGroupRow copyWithCompanion(ServerGroupsCompanion data) {
    return ServerGroupRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAtEpochMs: data.createdAtEpochMs.present
          ? data.createdAtEpochMs.value
          : this.createdAtEpochMs,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerGroupRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAtEpochMs, updatedAtEpochMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerGroupRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ServerGroupsCompanion extends UpdateCompanion<ServerGroupRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ServerGroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServerGroupsCompanion.insert({
    required String id,
    required String name,
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ServerGroupRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServerGroupsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ServerGroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAtEpochMs.present) {
      map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs.value);
    }
    if (updatedAtEpochMs.present) {
      map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServerGroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServersTable extends Servers with TableInfo<$ServersTable, ServerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hostMeta = const VerificationMeta('host');
  @override
  late final GeneratedColumn<String> host = GeneratedColumn<String>(
    'host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authMethodValueMeta = const VerificationMeta(
    'authMethodValue',
  );
  @override
  late final GeneratedColumn<String> authMethodValue = GeneratedColumn<String>(
    'auth_method_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sshKeyIdMeta = const VerificationMeta(
    'sshKeyId',
  );
  @override
  late final GeneratedColumn<String> sshKeyId = GeneratedColumn<String>(
    'ssh_key_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ssh_key_metadata_entries (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES server_groups (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _createdAtEpochMsMeta = const VerificationMeta(
    'createdAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> createdAtEpochMs = GeneratedColumn<int>(
    'created_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtEpochMsMeta = const VerificationMeta(
    'updatedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtEpochMs = GeneratedColumn<int>(
    'updated_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    host,
    port,
    username,
    authMethodValue,
    sshKeyId,
    groupId,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'servers';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('host')) {
      context.handle(
        _hostMeta,
        host.isAcceptableOrUnknown(data['host']!, _hostMeta),
      );
    } else if (isInserting) {
      context.missing(_hostMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    } else if (isInserting) {
      context.missing(_portMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('auth_method_value')) {
      context.handle(
        _authMethodValueMeta,
        authMethodValue.isAcceptableOrUnknown(
          data['auth_method_value']!,
          _authMethodValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_authMethodValueMeta);
    }
    if (data.containsKey('ssh_key_id')) {
      context.handle(
        _sshKeyIdMeta,
        sshKeyId.isAcceptableOrUnknown(data['ssh_key_id']!, _sshKeyIdMeta),
      );
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    }
    if (data.containsKey('created_at_epoch_ms')) {
      context.handle(
        _createdAtEpochMsMeta,
        createdAtEpochMs.isAcceptableOrUnknown(
          data['created_at_epoch_ms']!,
          _createdAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtEpochMsMeta);
    }
    if (data.containsKey('updated_at_epoch_ms')) {
      context.handle(
        _updatedAtEpochMsMeta,
        updatedAtEpochMs.isAcceptableOrUnknown(
          data['updated_at_epoch_ms']!,
          _updatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      host: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}host'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      authMethodValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_method_value'],
      )!,
      sshKeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ssh_key_id'],
      ),
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      ),
      createdAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch_ms'],
      )!,
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_epoch_ms'],
      )!,
    );
  }

  @override
  $ServersTable createAlias(String alias) {
    return $ServersTable(attachedDatabase, alias);
  }
}

class ServerRow extends DataClass implements Insertable<ServerRow> {
  final String id;
  final String name;
  final String host;
  final int port;
  final String username;
  final String authMethodValue;
  final String? sshKeyId;
  final String? groupId;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const ServerRow({
    required this.id,
    required this.name,
    required this.host,
    required this.port,
    required this.username,
    required this.authMethodValue,
    this.sshKeyId,
    this.groupId,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['host'] = Variable<String>(host);
    map['port'] = Variable<int>(port);
    map['username'] = Variable<String>(username);
    map['auth_method_value'] = Variable<String>(authMethodValue);
    if (!nullToAbsent || sshKeyId != null) {
      map['ssh_key_id'] = Variable<String>(sshKeyId);
    }
    if (!nullToAbsent || groupId != null) {
      map['group_id'] = Variable<String>(groupId);
    }
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ServersCompanion toCompanion(bool nullToAbsent) {
    return ServersCompanion(
      id: Value(id),
      name: Value(name),
      host: Value(host),
      port: Value(port),
      username: Value(username),
      authMethodValue: Value(authMethodValue),
      sshKeyId: sshKeyId == null && nullToAbsent
          ? const Value.absent()
          : Value(sshKeyId),
      groupId: groupId == null && nullToAbsent
          ? const Value.absent()
          : Value(groupId),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ServerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      host: serializer.fromJson<String>(json['host']),
      port: serializer.fromJson<int>(json['port']),
      username: serializer.fromJson<String>(json['username']),
      authMethodValue: serializer.fromJson<String>(json['authMethodValue']),
      sshKeyId: serializer.fromJson<String?>(json['sshKeyId']),
      groupId: serializer.fromJson<String?>(json['groupId']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'host': serializer.toJson<String>(host),
      'port': serializer.toJson<int>(port),
      'username': serializer.toJson<String>(username),
      'authMethodValue': serializer.toJson<String>(authMethodValue),
      'sshKeyId': serializer.toJson<String?>(sshKeyId),
      'groupId': serializer.toJson<String?>(groupId),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ServerRow copyWith({
    String? id,
    String? name,
    String? host,
    int? port,
    String? username,
    String? authMethodValue,
    Value<String?> sshKeyId = const Value.absent(),
    Value<String?> groupId = const Value.absent(),
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => ServerRow(
    id: id ?? this.id,
    name: name ?? this.name,
    host: host ?? this.host,
    port: port ?? this.port,
    username: username ?? this.username,
    authMethodValue: authMethodValue ?? this.authMethodValue,
    sshKeyId: sshKeyId.present ? sshKeyId.value : this.sshKeyId,
    groupId: groupId.present ? groupId.value : this.groupId,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ServerRow copyWithCompanion(ServersCompanion data) {
    return ServerRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      host: data.host.present ? data.host.value : this.host,
      port: data.port.present ? data.port.value : this.port,
      username: data.username.present ? data.username.value : this.username,
      authMethodValue: data.authMethodValue.present
          ? data.authMethodValue.value
          : this.authMethodValue,
      sshKeyId: data.sshKeyId.present ? data.sshKeyId.value : this.sshKeyId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      createdAtEpochMs: data.createdAtEpochMs.present
          ? data.createdAtEpochMs.value
          : this.createdAtEpochMs,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('username: $username, ')
          ..write('authMethodValue: $authMethodValue, ')
          ..write('sshKeyId: $sshKeyId, ')
          ..write('groupId: $groupId, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    host,
    port,
    username,
    authMethodValue,
    sshKeyId,
    groupId,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.host == this.host &&
          other.port == this.port &&
          other.username == this.username &&
          other.authMethodValue == this.authMethodValue &&
          other.sshKeyId == this.sshKeyId &&
          other.groupId == this.groupId &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ServersCompanion extends UpdateCompanion<ServerRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> host;
  final Value<int> port;
  final Value<String> username;
  final Value<String> authMethodValue;
  final Value<String?> sshKeyId;
  final Value<String?> groupId;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ServersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.host = const Value.absent(),
    this.port = const Value.absent(),
    this.username = const Value.absent(),
    this.authMethodValue = const Value.absent(),
    this.sshKeyId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServersCompanion.insert({
    required String id,
    required String name,
    required String host,
    required int port,
    required String username,
    required String authMethodValue,
    this.sshKeyId = const Value.absent(),
    this.groupId = const Value.absent(),
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       host = Value(host),
       port = Value(port),
       username = Value(username),
       authMethodValue = Value(authMethodValue),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ServerRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? host,
    Expression<int>? port,
    Expression<String>? username,
    Expression<String>? authMethodValue,
    Expression<String>? sshKeyId,
    Expression<String>? groupId,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (username != null) 'username': username,
      if (authMethodValue != null) 'auth_method_value': authMethodValue,
      if (sshKeyId != null) 'ssh_key_id': sshKeyId,
      if (groupId != null) 'group_id': groupId,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? host,
    Value<int>? port,
    Value<String>? username,
    Value<String>? authMethodValue,
    Value<String?>? sshKeyId,
    Value<String?>? groupId,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ServersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      host: host ?? this.host,
      port: port ?? this.port,
      username: username ?? this.username,
      authMethodValue: authMethodValue ?? this.authMethodValue,
      sshKeyId: sshKeyId ?? this.sshKeyId,
      groupId: groupId ?? this.groupId,
      createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (host.present) {
      map['host'] = Variable<String>(host.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (authMethodValue.present) {
      map['auth_method_value'] = Variable<String>(authMethodValue.value);
    }
    if (sshKeyId.present) {
      map['ssh_key_id'] = Variable<String>(sshKeyId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (createdAtEpochMs.present) {
      map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs.value);
    }
    if (updatedAtEpochMs.present) {
      map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('username: $username, ')
          ..write('authMethodValue: $authMethodValue, ')
          ..write('sshKeyId: $sshKeyId, ')
          ..write('groupId: $groupId, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServerTagsTable extends ServerTags
    with TableInfo<$ServerTagsTable, ServerTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServerTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _createdAtEpochMsMeta = const VerificationMeta(
    'createdAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> createdAtEpochMs = GeneratedColumn<int>(
    'created_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAtEpochMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'server_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerTagRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at_epoch_ms')) {
      context.handle(
        _createdAtEpochMsMeta,
        createdAtEpochMs.isAcceptableOrUnknown(
          data['created_at_epoch_ms']!,
          _createdAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServerTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerTagRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch_ms'],
      )!,
    );
  }

  @override
  $ServerTagsTable createAlias(String alias) {
    return $ServerTagsTable(attachedDatabase, alias);
  }
}

class ServerTagRow extends DataClass implements Insertable<ServerTagRow> {
  final String id;
  final String name;
  final int createdAtEpochMs;
  const ServerTagRow({
    required this.id,
    required this.name,
    required this.createdAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    return map;
  }

  ServerTagsCompanion toCompanion(bool nullToAbsent) {
    return ServerTagsCompanion(
      id: Value(id),
      name: Value(name),
      createdAtEpochMs: Value(createdAtEpochMs),
    );
  }

  factory ServerTagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerTagRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
    };
  }

  ServerTagRow copyWith({String? id, String? name, int? createdAtEpochMs}) =>
      ServerTagRow(
        id: id ?? this.id,
        name: name ?? this.name,
        createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
      );
  ServerTagRow copyWithCompanion(ServerTagsCompanion data) {
    return ServerTagRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAtEpochMs: data.createdAtEpochMs.present
          ? data.createdAtEpochMs.value
          : this.createdAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerTagRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAtEpochMs: $createdAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAtEpochMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerTagRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAtEpochMs == this.createdAtEpochMs);
}

class ServerTagsCompanion extends UpdateCompanion<ServerTagRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> createdAtEpochMs;
  final Value<int> rowid;
  const ServerTagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServerTagsCompanion.insert({
    required String id,
    required String name,
    required int createdAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAtEpochMs = Value(createdAtEpochMs);
  static Insertable<ServerTagRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? createdAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServerTagsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? createdAtEpochMs,
    Value<int>? rowid,
  }) {
    return ServerTagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAtEpochMs.present) {
      map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServerTagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServerTagLinksTable extends ServerTagLinks
    with TableInfo<$ServerTagLinksTable, ServerTagLinkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServerTagLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES servers (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<String> tagId = GeneratedColumn<String>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES server_tags (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [serverId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'server_tag_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerTagLinkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {serverId, tagId};
  @override
  ServerTagLinkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerTagLinkRow(
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag_id'],
      )!,
    );
  }

  @override
  $ServerTagLinksTable createAlias(String alias) {
    return $ServerTagLinksTable(attachedDatabase, alias);
  }
}

class ServerTagLinkRow extends DataClass
    implements Insertable<ServerTagLinkRow> {
  final String serverId;
  final String tagId;
  const ServerTagLinkRow({required this.serverId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['server_id'] = Variable<String>(serverId);
    map['tag_id'] = Variable<String>(tagId);
    return map;
  }

  ServerTagLinksCompanion toCompanion(bool nullToAbsent) {
    return ServerTagLinksCompanion(
      serverId: Value(serverId),
      tagId: Value(tagId),
    );
  }

  factory ServerTagLinkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerTagLinkRow(
      serverId: serializer.fromJson<String>(json['serverId']),
      tagId: serializer.fromJson<String>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'serverId': serializer.toJson<String>(serverId),
      'tagId': serializer.toJson<String>(tagId),
    };
  }

  ServerTagLinkRow copyWith({String? serverId, String? tagId}) =>
      ServerTagLinkRow(
        serverId: serverId ?? this.serverId,
        tagId: tagId ?? this.tagId,
      );
  ServerTagLinkRow copyWithCompanion(ServerTagLinksCompanion data) {
    return ServerTagLinkRow(
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerTagLinkRow(')
          ..write('serverId: $serverId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(serverId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerTagLinkRow &&
          other.serverId == this.serverId &&
          other.tagId == this.tagId);
}

class ServerTagLinksCompanion extends UpdateCompanion<ServerTagLinkRow> {
  final Value<String> serverId;
  final Value<String> tagId;
  final Value<int> rowid;
  const ServerTagLinksCompanion({
    this.serverId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServerTagLinksCompanion.insert({
    required String serverId,
    required String tagId,
    this.rowid = const Value.absent(),
  }) : serverId = Value(serverId),
       tagId = Value(tagId);
  static Insertable<ServerTagLinkRow> custom({
    Expression<String>? serverId,
    Expression<String>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (serverId != null) 'server_id': serverId,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServerTagLinksCompanion copyWith({
    Value<String>? serverId,
    Value<String>? tagId,
    Value<int>? rowid,
  }) {
    return ServerTagLinksCompanion(
      serverId: serverId ?? this.serverId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<String>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServerTagLinksCompanion(')
          ..write('serverId: $serverId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrustedHostFingerprintsTable extends TrustedHostFingerprints
    with TableInfo<$TrustedHostFingerprintsTable, TrustedHostFingerprintRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrustedHostFingerprintsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _hostKeyMeta = const VerificationMeta(
    'hostKey',
  );
  @override
  late final GeneratedColumn<String> hostKey = GeneratedColumn<String>(
    'host_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hostMeta = const VerificationMeta('host');
  @override
  late final GeneratedColumn<String> host = GeneratedColumn<String>(
    'host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyTypeMeta = const VerificationMeta(
    'keyType',
  );
  @override
  late final GeneratedColumn<String> keyType = GeneratedColumn<String>(
    'key_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fingerprintMeta = const VerificationMeta(
    'fingerprint',
  );
  @override
  late final GeneratedColumn<String> fingerprint = GeneratedColumn<String>(
    'fingerprint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trustedAtEpochMsMeta = const VerificationMeta(
    'trustedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> trustedAtEpochMs = GeneratedColumn<int>(
    'trusted_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtEpochMsMeta = const VerificationMeta(
    'updatedAtEpochMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtEpochMs = GeneratedColumn<int>(
    'updated_at_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    hostKey,
    host,
    port,
    keyType,
    fingerprint,
    trustedAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trusted_host_fingerprints';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrustedHostFingerprintRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('host_key')) {
      context.handle(
        _hostKeyMeta,
        hostKey.isAcceptableOrUnknown(data['host_key']!, _hostKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_hostKeyMeta);
    }
    if (data.containsKey('host')) {
      context.handle(
        _hostMeta,
        host.isAcceptableOrUnknown(data['host']!, _hostMeta),
      );
    } else if (isInserting) {
      context.missing(_hostMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    } else if (isInserting) {
      context.missing(_portMeta);
    }
    if (data.containsKey('key_type')) {
      context.handle(
        _keyTypeMeta,
        keyType.isAcceptableOrUnknown(data['key_type']!, _keyTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_keyTypeMeta);
    }
    if (data.containsKey('fingerprint')) {
      context.handle(
        _fingerprintMeta,
        fingerprint.isAcceptableOrUnknown(
          data['fingerprint']!,
          _fingerprintMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fingerprintMeta);
    }
    if (data.containsKey('trusted_at_epoch_ms')) {
      context.handle(
        _trustedAtEpochMsMeta,
        trustedAtEpochMs.isAcceptableOrUnknown(
          data['trusted_at_epoch_ms']!,
          _trustedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trustedAtEpochMsMeta);
    }
    if (data.containsKey('updated_at_epoch_ms')) {
      context.handle(
        _updatedAtEpochMsMeta,
        updatedAtEpochMs.isAcceptableOrUnknown(
          data['updated_at_epoch_ms']!,
          _updatedAtEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtEpochMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {hostKey};
  @override
  TrustedHostFingerprintRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrustedHostFingerprintRow(
      hostKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}host_key'],
      )!,
      host: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}host'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      keyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_type'],
      )!,
      fingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fingerprint'],
      )!,
      trustedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trusted_at_epoch_ms'],
      )!,
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_epoch_ms'],
      )!,
    );
  }

  @override
  $TrustedHostFingerprintsTable createAlias(String alias) {
    return $TrustedHostFingerprintsTable(attachedDatabase, alias);
  }
}

class TrustedHostFingerprintRow extends DataClass
    implements Insertable<TrustedHostFingerprintRow> {
  final String hostKey;
  final String host;
  final int port;
  final String keyType;
  final String fingerprint;
  final int trustedAtEpochMs;
  final int updatedAtEpochMs;
  const TrustedHostFingerprintRow({
    required this.hostKey,
    required this.host,
    required this.port,
    required this.keyType,
    required this.fingerprint,
    required this.trustedAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['host_key'] = Variable<String>(hostKey);
    map['host'] = Variable<String>(host);
    map['port'] = Variable<int>(port);
    map['key_type'] = Variable<String>(keyType);
    map['fingerprint'] = Variable<String>(fingerprint);
    map['trusted_at_epoch_ms'] = Variable<int>(trustedAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  TrustedHostFingerprintsCompanion toCompanion(bool nullToAbsent) {
    return TrustedHostFingerprintsCompanion(
      hostKey: Value(hostKey),
      host: Value(host),
      port: Value(port),
      keyType: Value(keyType),
      fingerprint: Value(fingerprint),
      trustedAtEpochMs: Value(trustedAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory TrustedHostFingerprintRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrustedHostFingerprintRow(
      hostKey: serializer.fromJson<String>(json['hostKey']),
      host: serializer.fromJson<String>(json['host']),
      port: serializer.fromJson<int>(json['port']),
      keyType: serializer.fromJson<String>(json['keyType']),
      fingerprint: serializer.fromJson<String>(json['fingerprint']),
      trustedAtEpochMs: serializer.fromJson<int>(json['trustedAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'hostKey': serializer.toJson<String>(hostKey),
      'host': serializer.toJson<String>(host),
      'port': serializer.toJson<int>(port),
      'keyType': serializer.toJson<String>(keyType),
      'fingerprint': serializer.toJson<String>(fingerprint),
      'trustedAtEpochMs': serializer.toJson<int>(trustedAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  TrustedHostFingerprintRow copyWith({
    String? hostKey,
    String? host,
    int? port,
    String? keyType,
    String? fingerprint,
    int? trustedAtEpochMs,
    int? updatedAtEpochMs,
  }) => TrustedHostFingerprintRow(
    hostKey: hostKey ?? this.hostKey,
    host: host ?? this.host,
    port: port ?? this.port,
    keyType: keyType ?? this.keyType,
    fingerprint: fingerprint ?? this.fingerprint,
    trustedAtEpochMs: trustedAtEpochMs ?? this.trustedAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  TrustedHostFingerprintRow copyWithCompanion(
    TrustedHostFingerprintsCompanion data,
  ) {
    return TrustedHostFingerprintRow(
      hostKey: data.hostKey.present ? data.hostKey.value : this.hostKey,
      host: data.host.present ? data.host.value : this.host,
      port: data.port.present ? data.port.value : this.port,
      keyType: data.keyType.present ? data.keyType.value : this.keyType,
      fingerprint: data.fingerprint.present
          ? data.fingerprint.value
          : this.fingerprint,
      trustedAtEpochMs: data.trustedAtEpochMs.present
          ? data.trustedAtEpochMs.value
          : this.trustedAtEpochMs,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrustedHostFingerprintRow(')
          ..write('hostKey: $hostKey, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('keyType: $keyType, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('trustedAtEpochMs: $trustedAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    hostKey,
    host,
    port,
    keyType,
    fingerprint,
    trustedAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrustedHostFingerprintRow &&
          other.hostKey == this.hostKey &&
          other.host == this.host &&
          other.port == this.port &&
          other.keyType == this.keyType &&
          other.fingerprint == this.fingerprint &&
          other.trustedAtEpochMs == this.trustedAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class TrustedHostFingerprintsCompanion
    extends UpdateCompanion<TrustedHostFingerprintRow> {
  final Value<String> hostKey;
  final Value<String> host;
  final Value<int> port;
  final Value<String> keyType;
  final Value<String> fingerprint;
  final Value<int> trustedAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const TrustedHostFingerprintsCompanion({
    this.hostKey = const Value.absent(),
    this.host = const Value.absent(),
    this.port = const Value.absent(),
    this.keyType = const Value.absent(),
    this.fingerprint = const Value.absent(),
    this.trustedAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrustedHostFingerprintsCompanion.insert({
    required String hostKey,
    required String host,
    required int port,
    required String keyType,
    required String fingerprint,
    required int trustedAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : hostKey = Value(hostKey),
       host = Value(host),
       port = Value(port),
       keyType = Value(keyType),
       fingerprint = Value(fingerprint),
       trustedAtEpochMs = Value(trustedAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<TrustedHostFingerprintRow> custom({
    Expression<String>? hostKey,
    Expression<String>? host,
    Expression<int>? port,
    Expression<String>? keyType,
    Expression<String>? fingerprint,
    Expression<int>? trustedAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (hostKey != null) 'host_key': hostKey,
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (keyType != null) 'key_type': keyType,
      if (fingerprint != null) 'fingerprint': fingerprint,
      if (trustedAtEpochMs != null) 'trusted_at_epoch_ms': trustedAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrustedHostFingerprintsCompanion copyWith({
    Value<String>? hostKey,
    Value<String>? host,
    Value<int>? port,
    Value<String>? keyType,
    Value<String>? fingerprint,
    Value<int>? trustedAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return TrustedHostFingerprintsCompanion(
      hostKey: hostKey ?? this.hostKey,
      host: host ?? this.host,
      port: port ?? this.port,
      keyType: keyType ?? this.keyType,
      fingerprint: fingerprint ?? this.fingerprint,
      trustedAtEpochMs: trustedAtEpochMs ?? this.trustedAtEpochMs,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (hostKey.present) {
      map['host_key'] = Variable<String>(hostKey.value);
    }
    if (host.present) {
      map['host'] = Variable<String>(host.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (keyType.present) {
      map['key_type'] = Variable<String>(keyType.value);
    }
    if (fingerprint.present) {
      map['fingerprint'] = Variable<String>(fingerprint.value);
    }
    if (trustedAtEpochMs.present) {
      map['trusted_at_epoch_ms'] = Variable<int>(trustedAtEpochMs.value);
    }
    if (updatedAtEpochMs.present) {
      map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrustedHostFingerprintsCompanion(')
          ..write('hostKey: $hostKey, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('keyType: $keyType, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('trustedAtEpochMs: $trustedAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppLockConfigsTable appLockConfigs = $AppLockConfigsTable(this);
  late final $SshKeyMetadataEntriesTable sshKeyMetadataEntries =
      $SshKeyMetadataEntriesTable(this);
  late final $DiagnosticEntriesTable diagnosticEntries =
      $DiagnosticEntriesTable(this);
  late final $ServerGroupsTable serverGroups = $ServerGroupsTable(this);
  late final $ServersTable servers = $ServersTable(this);
  late final $ServerTagsTable serverTags = $ServerTagsTable(this);
  late final $ServerTagLinksTable serverTagLinks = $ServerTagLinksTable(this);
  late final $TrustedHostFingerprintsTable trustedHostFingerprints =
      $TrustedHostFingerprintsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appLockConfigs,
    sshKeyMetadataEntries,
    diagnosticEntries,
    serverGroups,
    servers,
    serverTags,
    serverTagLinks,
    trustedHostFingerprints,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ssh_key_metadata_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('servers', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'server_groups',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('servers', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'servers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('server_tag_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'server_tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('server_tag_links', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$AppLockConfigsTableCreateCompanionBuilder =
    AppLockConfigsCompanion Function({
      Value<int> id,
      Value<bool> isConfigured,
      Value<bool> biometricEnabled,
      required String timeoutValue,
      Value<int> failedAttempts,
      Value<int?> lockoutUntilEpochMs,
      required int updatedAtEpochMs,
    });
typedef $$AppLockConfigsTableUpdateCompanionBuilder =
    AppLockConfigsCompanion Function({
      Value<int> id,
      Value<bool> isConfigured,
      Value<bool> biometricEnabled,
      Value<String> timeoutValue,
      Value<int> failedAttempts,
      Value<int?> lockoutUntilEpochMs,
      Value<int> updatedAtEpochMs,
    });

class $$AppLockConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $AppLockConfigsTable> {
  $$AppLockConfigsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isConfigured => $composableBuilder(
    column: $table.isConfigured,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeoutValue => $composableBuilder(
    column: $table.timeoutValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get failedAttempts => $composableBuilder(
    column: $table.failedAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lockoutUntilEpochMs => $composableBuilder(
    column: $table.lockoutUntilEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppLockConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppLockConfigsTable> {
  $$AppLockConfigsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isConfigured => $composableBuilder(
    column: $table.isConfigured,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeoutValue => $composableBuilder(
    column: $table.timeoutValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get failedAttempts => $composableBuilder(
    column: $table.failedAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lockoutUntilEpochMs => $composableBuilder(
    column: $table.lockoutUntilEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppLockConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppLockConfigsTable> {
  $$AppLockConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isConfigured => $composableBuilder(
    column: $table.isConfigured,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timeoutValue => $composableBuilder(
    column: $table.timeoutValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get failedAttempts => $composableBuilder(
    column: $table.failedAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lockoutUntilEpochMs => $composableBuilder(
    column: $table.lockoutUntilEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );
}

class $$AppLockConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppLockConfigsTable,
          AppLockConfig,
          $$AppLockConfigsTableFilterComposer,
          $$AppLockConfigsTableOrderingComposer,
          $$AppLockConfigsTableAnnotationComposer,
          $$AppLockConfigsTableCreateCompanionBuilder,
          $$AppLockConfigsTableUpdateCompanionBuilder,
          (
            AppLockConfig,
            BaseReferences<_$AppDatabase, $AppLockConfigsTable, AppLockConfig>,
          ),
          AppLockConfig,
          PrefetchHooks Function()
        > {
  $$AppLockConfigsTableTableManager(
    _$AppDatabase db,
    $AppLockConfigsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppLockConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppLockConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppLockConfigsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isConfigured = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<String> timeoutValue = const Value.absent(),
                Value<int> failedAttempts = const Value.absent(),
                Value<int?> lockoutUntilEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
              }) => AppLockConfigsCompanion(
                id: id,
                isConfigured: isConfigured,
                biometricEnabled: biometricEnabled,
                timeoutValue: timeoutValue,
                failedAttempts: failedAttempts,
                lockoutUntilEpochMs: lockoutUntilEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isConfigured = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                required String timeoutValue,
                Value<int> failedAttempts = const Value.absent(),
                Value<int?> lockoutUntilEpochMs = const Value.absent(),
                required int updatedAtEpochMs,
              }) => AppLockConfigsCompanion.insert(
                id: id,
                isConfigured: isConfigured,
                biometricEnabled: biometricEnabled,
                timeoutValue: timeoutValue,
                failedAttempts: failedAttempts,
                lockoutUntilEpochMs: lockoutUntilEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppLockConfigsTable, AppLockConfig>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppLockConfigsTable,
                    AppLockConfig
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppLockConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppLockConfigsTable,
      AppLockConfig,
      $$AppLockConfigsTableFilterComposer,
      $$AppLockConfigsTableOrderingComposer,
      $$AppLockConfigsTableAnnotationComposer,
      $$AppLockConfigsTableCreateCompanionBuilder,
      $$AppLockConfigsTableUpdateCompanionBuilder,
      (
        AppLockConfig,
        BaseReferences<_$AppDatabase, $AppLockConfigsTable, AppLockConfig>,
      ),
      AppLockConfig,
      PrefetchHooks Function()
    >;
typedef $$SshKeyMetadataEntriesTableCreateCompanionBuilder =
    SshKeyMetadataEntriesCompanion Function({
      required String id,
      required String name,
      required String fingerprint,
      required String keyTypeValue,
      Value<bool> hasPassphrase,
      Value<bool> passphraseSaved,
      required String storageModeValue,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$SshKeyMetadataEntriesTableUpdateCompanionBuilder =
    SshKeyMetadataEntriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> fingerprint,
      Value<String> keyTypeValue,
      Value<bool> hasPassphrase,
      Value<bool> passphraseSaved,
      Value<String> storageModeValue,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$SshKeyMetadataEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SshKeyMetadataEntriesTable,
          SshKeyMetadataEntry
        > {
  $$SshKeyMetadataEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ServersTable, List<ServerRow>> _serversRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.servers,
    aliasName: 'ssh_key_metadata_entries__id__servers__ssh_key_id',
  );

  $$ServersTableProcessedTableManager get serversRefs {
    final manager = $$ServersTableTableManager(
      $_db,
      $_db.servers,
    ).filter((f) => f.sshKeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_serversRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SshKeyMetadataEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SshKeyMetadataEntriesTable> {
  $$SshKeyMetadataEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyTypeValue => $composableBuilder(
    column: $table.keyTypeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasPassphrase => $composableBuilder(
    column: $table.hasPassphrase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get passphraseSaved => $composableBuilder(
    column: $table.passphraseSaved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storageModeValue => $composableBuilder(
    column: $table.storageModeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> serversRefs(
    Expression<bool> Function($$ServersTableFilterComposer f) f,
  ) {
    final $$ServersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servers,
      getReferencedColumn: (t) => t.sshKeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServersTableFilterComposer(
            $db: $db,
            $table: $db.servers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SshKeyMetadataEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SshKeyMetadataEntriesTable> {
  $$SshKeyMetadataEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyTypeValue => $composableBuilder(
    column: $table.keyTypeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasPassphrase => $composableBuilder(
    column: $table.hasPassphrase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get passphraseSaved => $composableBuilder(
    column: $table.passphraseSaved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storageModeValue => $composableBuilder(
    column: $table.storageModeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SshKeyMetadataEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SshKeyMetadataEntriesTable> {
  $$SshKeyMetadataEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keyTypeValue => $composableBuilder(
    column: $table.keyTypeValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasPassphrase => $composableBuilder(
    column: $table.hasPassphrase,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get passphraseSaved => $composableBuilder(
    column: $table.passphraseSaved,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storageModeValue => $composableBuilder(
    column: $table.storageModeValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  Expression<T> serversRefs<T extends Object>(
    Expression<T> Function($$ServersTableAnnotationComposer a) f,
  ) {
    final $$ServersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servers,
      getReferencedColumn: (t) => t.sshKeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServersTableAnnotationComposer(
            $db: $db,
            $table: $db.servers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SshKeyMetadataEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SshKeyMetadataEntriesTable,
          SshKeyMetadataEntry,
          $$SshKeyMetadataEntriesTableFilterComposer,
          $$SshKeyMetadataEntriesTableOrderingComposer,
          $$SshKeyMetadataEntriesTableAnnotationComposer,
          $$SshKeyMetadataEntriesTableCreateCompanionBuilder,
          $$SshKeyMetadataEntriesTableUpdateCompanionBuilder,
          (SshKeyMetadataEntry, $$SshKeyMetadataEntriesTableReferences),
          SshKeyMetadataEntry,
          PrefetchHooks Function({bool serversRefs})
        > {
  $$SshKeyMetadataEntriesTableTableManager(
    _$AppDatabase db,
    $SshKeyMetadataEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SshKeyMetadataEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SshKeyMetadataEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SshKeyMetadataEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> fingerprint = const Value.absent(),
                Value<String> keyTypeValue = const Value.absent(),
                Value<bool> hasPassphrase = const Value.absent(),
                Value<bool> passphraseSaved = const Value.absent(),
                Value<String> storageModeValue = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SshKeyMetadataEntriesCompanion(
                id: id,
                name: name,
                fingerprint: fingerprint,
                keyTypeValue: keyTypeValue,
                hasPassphrase: hasPassphrase,
                passphraseSaved: passphraseSaved,
                storageModeValue: storageModeValue,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String fingerprint,
                required String keyTypeValue,
                Value<bool> hasPassphrase = const Value.absent(),
                Value<bool> passphraseSaved = const Value.absent(),
                required String storageModeValue,
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => SshKeyMetadataEntriesCompanion.insert(
                id: id,
                name: name,
                fingerprint: fingerprint,
                keyTypeValue: keyTypeValue,
                hasPassphrase: hasPassphrase,
                passphraseSaved: passphraseSaved,
                storageModeValue: storageModeValue,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SshKeyMetadataEntriesTable, SshKeyMetadataEntry>(
                    table,
                  ),
                  $$SshKeyMetadataEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({serversRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (serversRefs) db.servers],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (serversRefs)
                    await $_getPrefetchedDataByColumns<
                      SshKeyMetadataEntry,
                      $SshKeyMetadataEntriesTable,
                      ServerRow,
                      $ServersTable
                    >(
                      currentTable: table,
                      referencedTable: $$SshKeyMetadataEntriesTableReferences
                          ._serversRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SshKeyMetadataEntriesTableReferences(
                            db,
                            table,
                            p0,
                          ).serversRefs,
                      currentColumn: 'id',
                      referencedColumn: 'ssh_key_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SshKeyMetadataEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SshKeyMetadataEntriesTable,
      SshKeyMetadataEntry,
      $$SshKeyMetadataEntriesTableFilterComposer,
      $$SshKeyMetadataEntriesTableOrderingComposer,
      $$SshKeyMetadataEntriesTableAnnotationComposer,
      $$SshKeyMetadataEntriesTableCreateCompanionBuilder,
      $$SshKeyMetadataEntriesTableUpdateCompanionBuilder,
      (SshKeyMetadataEntry, $$SshKeyMetadataEntriesTableReferences),
      SshKeyMetadataEntry,
      PrefetchHooks Function({bool serversRefs})
    >;
typedef $$DiagnosticEntriesTableCreateCompanionBuilder =
    DiagnosticEntriesCompanion Function({
      required String id,
      required String levelValue,
      required String category,
      required String message,
      required int createdAtEpochMs,
      Value<int> rowid,
    });
typedef $$DiagnosticEntriesTableUpdateCompanionBuilder =
    DiagnosticEntriesCompanion Function({
      Value<String> id,
      Value<String> levelValue,
      Value<String> category,
      Value<String> message,
      Value<int> createdAtEpochMs,
      Value<int> rowid,
    });

class $$DiagnosticEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DiagnosticEntriesTable> {
  $$DiagnosticEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get levelValue => $composableBuilder(
    column: $table.levelValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DiagnosticEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DiagnosticEntriesTable> {
  $$DiagnosticEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get levelValue => $composableBuilder(
    column: $table.levelValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiagnosticEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiagnosticEntriesTable> {
  $$DiagnosticEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get levelValue => $composableBuilder(
    column: $table.levelValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );
}

class $$DiagnosticEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiagnosticEntriesTable,
          DiagnosticEntry,
          $$DiagnosticEntriesTableFilterComposer,
          $$DiagnosticEntriesTableOrderingComposer,
          $$DiagnosticEntriesTableAnnotationComposer,
          $$DiagnosticEntriesTableCreateCompanionBuilder,
          $$DiagnosticEntriesTableUpdateCompanionBuilder,
          (
            DiagnosticEntry,
            BaseReferences<
              _$AppDatabase,
              $DiagnosticEntriesTable,
              DiagnosticEntry
            >,
          ),
          DiagnosticEntry,
          PrefetchHooks Function()
        > {
  $$DiagnosticEntriesTableTableManager(
    _$AppDatabase db,
    $DiagnosticEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> levelValue = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticEntriesCompanion(
                id: id,
                levelValue: levelValue,
                category: category,
                message: message,
                createdAtEpochMs: createdAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String levelValue,
                required String category,
                required String message,
                required int createdAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticEntriesCompanion.insert(
                id: id,
                levelValue: levelValue,
                category: category,
                message: message,
                createdAtEpochMs: createdAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiagnosticEntriesTable, DiagnosticEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DiagnosticEntriesTable,
                    DiagnosticEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DiagnosticEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiagnosticEntriesTable,
      DiagnosticEntry,
      $$DiagnosticEntriesTableFilterComposer,
      $$DiagnosticEntriesTableOrderingComposer,
      $$DiagnosticEntriesTableAnnotationComposer,
      $$DiagnosticEntriesTableCreateCompanionBuilder,
      $$DiagnosticEntriesTableUpdateCompanionBuilder,
      (
        DiagnosticEntry,
        BaseReferences<_$AppDatabase, $DiagnosticEntriesTable, DiagnosticEntry>,
      ),
      DiagnosticEntry,
      PrefetchHooks Function()
    >;
typedef $$ServerGroupsTableCreateCompanionBuilder =
    ServerGroupsCompanion Function({
      required String id,
      required String name,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$ServerGroupsTableUpdateCompanionBuilder =
    ServerGroupsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$ServerGroupsTableReferences
    extends BaseReferences<_$AppDatabase, $ServerGroupsTable, ServerGroupRow> {
  $$ServerGroupsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ServersTable, List<ServerRow>> _serversRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.servers,
    aliasName: 'server_groups__id__servers__group_id',
  );

  $$ServersTableProcessedTableManager get serversRefs {
    final manager = $$ServersTableTableManager(
      $_db,
      $_db.servers,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_serversRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServerGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $ServerGroupsTable> {
  $$ServerGroupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> serversRefs(
    Expression<bool> Function($$ServersTableFilterComposer f) f,
  ) {
    final $$ServersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servers,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServersTableFilterComposer(
            $db: $db,
            $table: $db.servers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServerGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServerGroupsTable> {
  $$ServerGroupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServerGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServerGroupsTable> {
  $$ServerGroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  Expression<T> serversRefs<T extends Object>(
    Expression<T> Function($$ServersTableAnnotationComposer a) f,
  ) {
    final $$ServersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servers,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServersTableAnnotationComposer(
            $db: $db,
            $table: $db.servers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServerGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServerGroupsTable,
          ServerGroupRow,
          $$ServerGroupsTableFilterComposer,
          $$ServerGroupsTableOrderingComposer,
          $$ServerGroupsTableAnnotationComposer,
          $$ServerGroupsTableCreateCompanionBuilder,
          $$ServerGroupsTableUpdateCompanionBuilder,
          (ServerGroupRow, $$ServerGroupsTableReferences),
          ServerGroupRow,
          PrefetchHooks Function({bool serversRefs})
        > {
  $$ServerGroupsTableTableManager(_$AppDatabase db, $ServerGroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServerGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServerGroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServerGroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServerGroupsCompanion(
                id: id,
                name: name,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ServerGroupsCompanion.insert(
                id: id,
                name: name,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServerGroupsTable, ServerGroupRow>(table),
                  $$ServerGroupsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({serversRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (serversRefs) db.servers],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (serversRefs)
                    await $_getPrefetchedDataByColumns<
                      ServerGroupRow,
                      $ServerGroupsTable,
                      ServerRow,
                      $ServersTable
                    >(
                      currentTable: table,
                      referencedTable: $$ServerGroupsTableReferences
                          ._serversRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ServerGroupsTableReferences(
                            db,
                            table,
                            p0,
                          ).serversRefs,
                      currentColumn: 'id',
                      referencedColumn: 'group_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ServerGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServerGroupsTable,
      ServerGroupRow,
      $$ServerGroupsTableFilterComposer,
      $$ServerGroupsTableOrderingComposer,
      $$ServerGroupsTableAnnotationComposer,
      $$ServerGroupsTableCreateCompanionBuilder,
      $$ServerGroupsTableUpdateCompanionBuilder,
      (ServerGroupRow, $$ServerGroupsTableReferences),
      ServerGroupRow,
      PrefetchHooks Function({bool serversRefs})
    >;
typedef $$ServersTableCreateCompanionBuilder = ServersCompanion Function({
  required String id,
  required String name,
  required String host,
  required int port,
  required String username,
  required String authMethodValue,
  Value<String?> sshKeyId,
  Value<String?> groupId,
  required int createdAtEpochMs,
  required int updatedAtEpochMs,
  Value<int> rowid,
});
typedef $$ServersTableUpdateCompanionBuilder = ServersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> host,
  Value<int> port,
  Value<String> username,
  Value<String> authMethodValue,
  Value<String?> sshKeyId,
  Value<String?> groupId,
  Value<int> createdAtEpochMs,
  Value<int> updatedAtEpochMs,
  Value<int> rowid,
});

final class $$ServersTableReferences
    extends BaseReferences<_$AppDatabase, $ServersTable, ServerRow> {
  $$ServersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SshKeyMetadataEntriesTable _sshKeyIdTable(_$AppDatabase db) => db
      .sshKeyMetadataEntries
      .createAlias('servers__ssh_key_id__ssh_key_metadata_entries__id');

  $$SshKeyMetadataEntriesTableProcessedTableManager? get sshKeyId {
    final $_column = $_itemColumn<String>('ssh_key_id');
    if ($_column == null) return null;
    final manager = $$SshKeyMetadataEntriesTableTableManager(
      $_db,
      $_db.sshKeyMetadataEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sshKeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ServerGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.serverGroups.createAlias('servers__group_id__server_groups__id');

  $$ServerGroupsTableProcessedTableManager? get groupId {
    final $_column = $_itemColumn<String>('group_id');
    if ($_column == null) return null;
    final manager = $$ServerGroupsTableTableManager(
      $_db,
      $_db.serverGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ServerTagLinksTable, List<ServerTagLinkRow>>
  _serverTagLinksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.serverTagLinks,
    aliasName: 'servers__id__server_tag_links__server_id',
  );

  $$ServerTagLinksTableProcessedTableManager get serverTagLinksRefs {
    final manager = $$ServerTagLinksTableTableManager(
      $_db,
      $_db.serverTagLinks,
    ).filter((f) => f.serverId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_serverTagLinksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServersTableFilterComposer
    extends Composer<_$AppDatabase, $ServersTable> {
  $$ServersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authMethodValue => $composableBuilder(
    column: $table.authMethodValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  $$SshKeyMetadataEntriesTableFilterComposer get sshKeyId {
    final $$SshKeyMetadataEntriesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sshKeyId,
          referencedTable: $db.sshKeyMetadataEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SshKeyMetadataEntriesTableFilterComposer(
                $db: $db,
                $table: $db.sshKeyMetadataEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ServerGroupsTableFilterComposer get groupId {
    final $$ServerGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.serverGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerGroupsTableFilterComposer(
            $db: $db,
            $table: $db.serverGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> serverTagLinksRefs(
    Expression<bool> Function($$ServerTagLinksTableFilterComposer f) f,
  ) {
    final $$ServerTagLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serverTagLinks,
      getReferencedColumn: (t) => t.serverId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerTagLinksTableFilterComposer(
            $db: $db,
            $table: $db.serverTagLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServersTableOrderingComposer
    extends Composer<_$AppDatabase, $ServersTable> {
  $$ServersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authMethodValue => $composableBuilder(
    column: $table.authMethodValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$SshKeyMetadataEntriesTableOrderingComposer get sshKeyId {
    final $$SshKeyMetadataEntriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sshKeyId,
          referencedTable: $db.sshKeyMetadataEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SshKeyMetadataEntriesTableOrderingComposer(
                $db: $db,
                $table: $db.sshKeyMetadataEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ServerGroupsTableOrderingComposer get groupId {
    final $$ServerGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.serverGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.serverGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServersTable> {
  $$ServersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get host =>
      $composableBuilder(column: $table.host, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get authMethodValue => $composableBuilder(
    column: $table.authMethodValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  $$SshKeyMetadataEntriesTableAnnotationComposer get sshKeyId {
    final $$SshKeyMetadataEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sshKeyId,
          referencedTable: $db.sshKeyMetadataEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SshKeyMetadataEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.sshKeyMetadataEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ServerGroupsTableAnnotationComposer get groupId {
    final $$ServerGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.serverGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.serverGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> serverTagLinksRefs<T extends Object>(
    Expression<T> Function($$ServerTagLinksTableAnnotationComposer a) f,
  ) {
    final $$ServerTagLinksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serverTagLinks,
      getReferencedColumn: (t) => t.serverId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerTagLinksTableAnnotationComposer(
            $db: $db,
            $table: $db.serverTagLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServersTable,
          ServerRow,
          $$ServersTableFilterComposer,
          $$ServersTableOrderingComposer,
          $$ServersTableAnnotationComposer,
          $$ServersTableCreateCompanionBuilder,
          $$ServersTableUpdateCompanionBuilder,
          (ServerRow, $$ServersTableReferences),
          ServerRow,
          PrefetchHooks Function({
            bool sshKeyId,
            bool groupId,
            bool serverTagLinksRefs,
          })
        > {
  $$ServersTableTableManager(_$AppDatabase db, $ServersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> host = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> authMethodValue = const Value.absent(),
                Value<String?> sshKeyId = const Value.absent(),
                Value<String?> groupId = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServersCompanion(
                id: id,
                name: name,
                host: host,
                port: port,
                username: username,
                authMethodValue: authMethodValue,
                sshKeyId: sshKeyId,
                groupId: groupId,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String host,
                required int port,
                required String username,
                required String authMethodValue,
                Value<String?> sshKeyId = const Value.absent(),
                Value<String?> groupId = const Value.absent(),
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ServersCompanion.insert(
                id: id,
                name: name,
                host: host,
                port: port,
                username: username,
                authMethodValue: authMethodValue,
                sshKeyId: sshKeyId,
                groupId: groupId,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServersTable, ServerRow>(table),
                  $$ServersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sshKeyId = false,
                groupId = false,
                serverTagLinksRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (serverTagLinksRefs) db.serverTagLinks,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sshKeyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sshKeyId,
                            referencedTable: $$ServersTableReferences
                                ._sshKeyIdTable(db),
                            referencedColumn: $$ServersTableReferences
                                ._sshKeyIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (groupId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.groupId,
                            referencedTable: $$ServersTableReferences
                                ._groupIdTable(db),
                            referencedColumn: $$ServersTableReferences
                                ._groupIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (serverTagLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          ServerRow,
                          $ServersTable,
                          ServerTagLinkRow,
                          $ServerTagLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ServersTableReferences
                              ._serverTagLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServersTableReferences(
                                db,
                                table,
                                p0,
                              ).serverTagLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'server_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ServersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServersTable,
      ServerRow,
      $$ServersTableFilterComposer,
      $$ServersTableOrderingComposer,
      $$ServersTableAnnotationComposer,
      $$ServersTableCreateCompanionBuilder,
      $$ServersTableUpdateCompanionBuilder,
      (ServerRow, $$ServersTableReferences),
      ServerRow,
      PrefetchHooks Function({
        bool sshKeyId,
        bool groupId,
        bool serverTagLinksRefs,
      })
    >;
typedef $$ServerTagsTableCreateCompanionBuilder = ServerTagsCompanion Function({
  required String id,
  required String name,
  required int createdAtEpochMs,
  Value<int> rowid,
});
typedef $$ServerTagsTableUpdateCompanionBuilder = ServerTagsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> createdAtEpochMs,
  Value<int> rowid,
});

final class $$ServerTagsTableReferences
    extends BaseReferences<_$AppDatabase, $ServerTagsTable, ServerTagRow> {
  $$ServerTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ServerTagLinksTable, List<ServerTagLinkRow>>
  _serverTagLinksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.serverTagLinks,
    aliasName: 'server_tags__id__server_tag_links__tag_id',
  );

  $$ServerTagLinksTableProcessedTableManager get serverTagLinksRefs {
    final manager = $$ServerTagLinksTableTableManager(
      $_db,
      $_db.serverTagLinks,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_serverTagLinksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServerTagsTableFilterComposer
    extends Composer<_$AppDatabase, $ServerTagsTable> {
  $$ServerTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> serverTagLinksRefs(
    Expression<bool> Function($$ServerTagLinksTableFilterComposer f) f,
  ) {
    final $$ServerTagLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serverTagLinks,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerTagLinksTableFilterComposer(
            $db: $db,
            $table: $db.serverTagLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServerTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServerTagsTable> {
  $$ServerTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServerTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServerTagsTable> {
  $$ServerTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  Expression<T> serverTagLinksRefs<T extends Object>(
    Expression<T> Function($$ServerTagLinksTableAnnotationComposer a) f,
  ) {
    final $$ServerTagLinksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serverTagLinks,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerTagLinksTableAnnotationComposer(
            $db: $db,
            $table: $db.serverTagLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServerTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServerTagsTable,
          ServerTagRow,
          $$ServerTagsTableFilterComposer,
          $$ServerTagsTableOrderingComposer,
          $$ServerTagsTableAnnotationComposer,
          $$ServerTagsTableCreateCompanionBuilder,
          $$ServerTagsTableUpdateCompanionBuilder,
          (ServerTagRow, $$ServerTagsTableReferences),
          ServerTagRow,
          PrefetchHooks Function({bool serverTagLinksRefs})
        > {
  $$ServerTagsTableTableManager(_$AppDatabase db, $ServerTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServerTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServerTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServerTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServerTagsCompanion(
                id: id,
                name: name,
                createdAtEpochMs: createdAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int createdAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ServerTagsCompanion.insert(
                id: id,
                name: name,
                createdAtEpochMs: createdAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServerTagsTable, ServerTagRow>(table),
                  $$ServerTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({serverTagLinksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (serverTagLinksRefs) db.serverTagLinks,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (serverTagLinksRefs)
                    await $_getPrefetchedDataByColumns<
                      ServerTagRow,
                      $ServerTagsTable,
                      ServerTagLinkRow,
                      $ServerTagLinksTable
                    >(
                      currentTable: table,
                      referencedTable: $$ServerTagsTableReferences
                          ._serverTagLinksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ServerTagsTableReferences(
                            db,
                            table,
                            p0,
                          ).serverTagLinksRefs,
                      currentColumn: 'id',
                      referencedColumn: 'tag_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ServerTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServerTagsTable,
      ServerTagRow,
      $$ServerTagsTableFilterComposer,
      $$ServerTagsTableOrderingComposer,
      $$ServerTagsTableAnnotationComposer,
      $$ServerTagsTableCreateCompanionBuilder,
      $$ServerTagsTableUpdateCompanionBuilder,
      (ServerTagRow, $$ServerTagsTableReferences),
      ServerTagRow,
      PrefetchHooks Function({bool serverTagLinksRefs})
    >;
typedef $$ServerTagLinksTableCreateCompanionBuilder =
    ServerTagLinksCompanion Function({
      required String serverId,
      required String tagId,
      Value<int> rowid,
    });
typedef $$ServerTagLinksTableUpdateCompanionBuilder =
    ServerTagLinksCompanion Function({
      Value<String> serverId,
      Value<String> tagId,
      Value<int> rowid,
    });

final class $$ServerTagLinksTableReferences
    extends
        BaseReferences<_$AppDatabase, $ServerTagLinksTable, ServerTagLinkRow> {
  $$ServerTagLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServersTable _serverIdTable(_$AppDatabase db) =>
      db.servers.createAlias('server_tag_links__server_id__servers__id');

  $$ServersTableProcessedTableManager get serverId {
    final $_column = $_itemColumn<String>('server_id')!;

    final manager = $$ServersTableTableManager(
      $_db,
      $_db.servers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serverIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ServerTagsTable _tagIdTable(_$AppDatabase db) =>
      db.serverTags.createAlias('server_tag_links__tag_id__server_tags__id');

  $$ServerTagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<String>('tag_id')!;

    final manager = $$ServerTagsTableTableManager(
      $_db,
      $_db.serverTags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ServerTagLinksTableFilterComposer
    extends Composer<_$AppDatabase, $ServerTagLinksTable> {
  $$ServerTagLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ServersTableFilterComposer get serverId {
    final $$ServersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serverId,
      referencedTable: $db.servers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServersTableFilterComposer(
            $db: $db,
            $table: $db.servers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServerTagsTableFilterComposer get tagId {
    final $$ServerTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.serverTags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerTagsTableFilterComposer(
            $db: $db,
            $table: $db.serverTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServerTagLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $ServerTagLinksTable> {
  $$ServerTagLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ServersTableOrderingComposer get serverId {
    final $$ServersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serverId,
      referencedTable: $db.servers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServersTableOrderingComposer(
            $db: $db,
            $table: $db.servers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServerTagsTableOrderingComposer get tagId {
    final $$ServerTagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.serverTags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerTagsTableOrderingComposer(
            $db: $db,
            $table: $db.serverTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServerTagLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServerTagLinksTable> {
  $$ServerTagLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ServersTableAnnotationComposer get serverId {
    final $$ServersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serverId,
      referencedTable: $db.servers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServersTableAnnotationComposer(
            $db: $db,
            $table: $db.servers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServerTagsTableAnnotationComposer get tagId {
    final $$ServerTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.serverTags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServerTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.serverTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServerTagLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServerTagLinksTable,
          ServerTagLinkRow,
          $$ServerTagLinksTableFilterComposer,
          $$ServerTagLinksTableOrderingComposer,
          $$ServerTagLinksTableAnnotationComposer,
          $$ServerTagLinksTableCreateCompanionBuilder,
          $$ServerTagLinksTableUpdateCompanionBuilder,
          (ServerTagLinkRow, $$ServerTagLinksTableReferences),
          ServerTagLinkRow,
          PrefetchHooks Function({bool serverId, bool tagId})
        > {
  $$ServerTagLinksTableTableManager(
    _$AppDatabase db,
    $ServerTagLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServerTagLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServerTagLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServerTagLinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> serverId = const Value.absent(),
                Value<String> tagId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServerTagLinksCompanion(
                serverId: serverId,
                tagId: tagId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String serverId,
                required String tagId,
                Value<int> rowid = const Value.absent(),
              }) => ServerTagLinksCompanion.insert(
                serverId: serverId,
                tagId: tagId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServerTagLinksTable, ServerTagLinkRow>(table),
                  $$ServerTagLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({serverId = false, tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (serverId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.serverId,
                        referencedTable: $$ServerTagLinksTableReferences
                            ._serverIdTable(db),
                        referencedColumn: $$ServerTagLinksTableReferences
                            ._serverIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (tagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tagId,
                        referencedTable: $$ServerTagLinksTableReferences
                            ._tagIdTable(db),
                        referencedColumn: $$ServerTagLinksTableReferences
                            ._tagIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ServerTagLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServerTagLinksTable,
      ServerTagLinkRow,
      $$ServerTagLinksTableFilterComposer,
      $$ServerTagLinksTableOrderingComposer,
      $$ServerTagLinksTableAnnotationComposer,
      $$ServerTagLinksTableCreateCompanionBuilder,
      $$ServerTagLinksTableUpdateCompanionBuilder,
      (ServerTagLinkRow, $$ServerTagLinksTableReferences),
      ServerTagLinkRow,
      PrefetchHooks Function({bool serverId, bool tagId})
    >;
typedef $$TrustedHostFingerprintsTableCreateCompanionBuilder =
    TrustedHostFingerprintsCompanion Function({
      required String hostKey,
      required String host,
      required int port,
      required String keyType,
      required String fingerprint,
      required int trustedAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$TrustedHostFingerprintsTableUpdateCompanionBuilder =
    TrustedHostFingerprintsCompanion Function({
      Value<String> hostKey,
      Value<String> host,
      Value<int> port,
      Value<String> keyType,
      Value<String> fingerprint,
      Value<int> trustedAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

class $$TrustedHostFingerprintsTableFilterComposer
    extends Composer<_$AppDatabase, $TrustedHostFingerprintsTable> {
  $$TrustedHostFingerprintsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get hostKey => $composableBuilder(
    column: $table.hostKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyType => $composableBuilder(
    column: $table.keyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trustedAtEpochMs => $composableBuilder(
    column: $table.trustedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrustedHostFingerprintsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrustedHostFingerprintsTable> {
  $$TrustedHostFingerprintsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get hostKey => $composableBuilder(
    column: $table.hostKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyType => $composableBuilder(
    column: $table.keyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trustedAtEpochMs => $composableBuilder(
    column: $table.trustedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrustedHostFingerprintsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrustedHostFingerprintsTable> {
  $$TrustedHostFingerprintsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get hostKey =>
      $composableBuilder(column: $table.hostKey, builder: (column) => column);

  GeneratedColumn<String> get host =>
      $composableBuilder(column: $table.host, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<String> get keyType =>
      $composableBuilder(column: $table.keyType, builder: (column) => column);

  GeneratedColumn<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<int> get trustedAtEpochMs => $composableBuilder(
    column: $table.trustedAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );
}

class $$TrustedHostFingerprintsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrustedHostFingerprintsTable,
          TrustedHostFingerprintRow,
          $$TrustedHostFingerprintsTableFilterComposer,
          $$TrustedHostFingerprintsTableOrderingComposer,
          $$TrustedHostFingerprintsTableAnnotationComposer,
          $$TrustedHostFingerprintsTableCreateCompanionBuilder,
          $$TrustedHostFingerprintsTableUpdateCompanionBuilder,
          (
            TrustedHostFingerprintRow,
            BaseReferences<
              _$AppDatabase,
              $TrustedHostFingerprintsTable,
              TrustedHostFingerprintRow
            >,
          ),
          TrustedHostFingerprintRow,
          PrefetchHooks Function()
        > {
  $$TrustedHostFingerprintsTableTableManager(
    _$AppDatabase db,
    $TrustedHostFingerprintsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrustedHostFingerprintsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TrustedHostFingerprintsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TrustedHostFingerprintsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> hostKey = const Value.absent(),
                Value<String> host = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> keyType = const Value.absent(),
                Value<String> fingerprint = const Value.absent(),
                Value<int> trustedAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrustedHostFingerprintsCompanion(
                hostKey: hostKey,
                host: host,
                port: port,
                keyType: keyType,
                fingerprint: fingerprint,
                trustedAtEpochMs: trustedAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String hostKey,
                required String host,
                required int port,
                required String keyType,
                required String fingerprint,
                required int trustedAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => TrustedHostFingerprintsCompanion.insert(
                hostKey: hostKey,
                host: host,
                port: port,
                keyType: keyType,
                fingerprint: fingerprint,
                trustedAtEpochMs: trustedAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TrustedHostFingerprintsTable,
                    TrustedHostFingerprintRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TrustedHostFingerprintsTable,
                    TrustedHostFingerprintRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrustedHostFingerprintsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrustedHostFingerprintsTable,
      TrustedHostFingerprintRow,
      $$TrustedHostFingerprintsTableFilterComposer,
      $$TrustedHostFingerprintsTableOrderingComposer,
      $$TrustedHostFingerprintsTableAnnotationComposer,
      $$TrustedHostFingerprintsTableCreateCompanionBuilder,
      $$TrustedHostFingerprintsTableUpdateCompanionBuilder,
      (
        TrustedHostFingerprintRow,
        BaseReferences<
          _$AppDatabase,
          $TrustedHostFingerprintsTable,
          TrustedHostFingerprintRow
        >,
      ),
      TrustedHostFingerprintRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppLockConfigsTableTableManager get appLockConfigs =>
      $$AppLockConfigsTableTableManager(_db, _db.appLockConfigs);
  $$SshKeyMetadataEntriesTableTableManager get sshKeyMetadataEntries =>
      $$SshKeyMetadataEntriesTableTableManager(_db, _db.sshKeyMetadataEntries);
  $$DiagnosticEntriesTableTableManager get diagnosticEntries =>
      $$DiagnosticEntriesTableTableManager(_db, _db.diagnosticEntries);
  $$ServerGroupsTableTableManager get serverGroups =>
      $$ServerGroupsTableTableManager(_db, _db.serverGroups);
  $$ServersTableTableManager get servers =>
      $$ServersTableTableManager(_db, _db.servers);
  $$ServerTagsTableTableManager get serverTags =>
      $$ServerTagsTableTableManager(_db, _db.serverTags);
  $$ServerTagLinksTableTableManager get serverTagLinks =>
      $$ServerTagLinksTableTableManager(_db, _db.serverTagLinks);
  $$TrustedHostFingerprintsTableTableManager get trustedHostFingerprints =>
      $$TrustedHostFingerprintsTableTableManager(
        _db,
        _db.trustedHostFingerprints,
      );
}
