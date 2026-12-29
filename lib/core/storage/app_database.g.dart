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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppLockConfigsTable appLockConfigs = $AppLockConfigsTable(this);
  late final $SshKeyMetadataEntriesTable sshKeyMetadataEntries =
      $SshKeyMetadataEntriesTable(this);
  late final $DiagnosticEntriesTable diagnosticEntries =
      $DiagnosticEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appLockConfigs,
    sshKeyMetadataEntries,
    diagnosticEntries,
  ];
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
          (
            SshKeyMetadataEntry,
            BaseReferences<
              _$AppDatabase,
              $SshKeyMetadataEntriesTable,
              SshKeyMetadataEntry
            >,
          ),
          SshKeyMetadataEntry,
          PrefetchHooks Function()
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
                  BaseReferences<
                    _$AppDatabase,
                    $SshKeyMetadataEntriesTable,
                    SshKeyMetadataEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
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
      (
        SshKeyMetadataEntry,
        BaseReferences<
          _$AppDatabase,
          $SshKeyMetadataEntriesTable,
          SshKeyMetadataEntry
        >,
      ),
      SshKeyMetadataEntry,
      PrefetchHooks Function()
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppLockConfigsTableTableManager get appLockConfigs =>
      $$AppLockConfigsTableTableManager(_db, _db.appLockConfigs);
  $$SshKeyMetadataEntriesTableTableManager get sshKeyMetadataEntries =>
      $$SshKeyMetadataEntriesTableTableManager(_db, _db.sshKeyMetadataEntries);
  $$DiagnosticEntriesTableTableManager get diagnosticEntries =>
      $$DiagnosticEntriesTableTableManager(_db, _db.diagnosticEntries);
}
