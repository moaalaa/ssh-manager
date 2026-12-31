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

class $ProjectsTable extends Projects
    with TableInfo<$ProjectsTable, ProjectRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remotePathMeta = const VerificationMeta(
    'remotePath',
  );
  @override
  late final GeneratedColumn<String> remotePath = GeneratedColumn<String>(
    'remote_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectTypeValueMeta = const VerificationMeta(
    'projectTypeValue',
  );
  @override
  late final GeneratedColumn<String> projectTypeValue = GeneratedColumn<String>(
    'project_type_value',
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
  static const VerificationMeta _connectionBehaviorValueMeta =
      const VerificationMeta('connectionBehaviorValue');
  @override
  late final GeneratedColumn<String> connectionBehaviorValue =
      GeneratedColumn<String>(
        'connection_behavior_value',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _notifyOnCommandCompleteMeta =
      const VerificationMeta('notifyOnCommandComplete');
  @override
  late final GeneratedColumn<bool> notifyOnCommandComplete =
      GeneratedColumn<bool>(
        'notify_on_command_complete',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notify_on_command_complete" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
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
    serverId,
    name,
    remotePath,
    projectTypeValue,
    sshKeyId,
    connectionBehaviorValue,
    notifyOnCommandComplete,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('remote_path')) {
      context.handle(
        _remotePathMeta,
        remotePath.isAcceptableOrUnknown(data['remote_path']!, _remotePathMeta),
      );
    } else if (isInserting) {
      context.missing(_remotePathMeta);
    }
    if (data.containsKey('project_type_value')) {
      context.handle(
        _projectTypeValueMeta,
        projectTypeValue.isAcceptableOrUnknown(
          data['project_type_value']!,
          _projectTypeValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_projectTypeValueMeta);
    }
    if (data.containsKey('ssh_key_id')) {
      context.handle(
        _sshKeyIdMeta,
        sshKeyId.isAcceptableOrUnknown(data['ssh_key_id']!, _sshKeyIdMeta),
      );
    }
    if (data.containsKey('connection_behavior_value')) {
      context.handle(
        _connectionBehaviorValueMeta,
        connectionBehaviorValue.isAcceptableOrUnknown(
          data['connection_behavior_value']!,
          _connectionBehaviorValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_connectionBehaviorValueMeta);
    }
    if (data.containsKey('notify_on_command_complete')) {
      context.handle(
        _notifyOnCommandCompleteMeta,
        notifyOnCommandComplete.isAcceptableOrUnknown(
          data['notify_on_command_complete']!,
          _notifyOnCommandCompleteMeta,
        ),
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
  ProjectRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      remotePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_path'],
      )!,
      projectTypeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_type_value'],
      )!,
      sshKeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ssh_key_id'],
      ),
      connectionBehaviorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}connection_behavior_value'],
      )!,
      notifyOnCommandComplete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_on_command_complete'],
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
  $ProjectsTable createAlias(String alias) {
    return $ProjectsTable(attachedDatabase, alias);
  }
}

class ProjectRow extends DataClass implements Insertable<ProjectRow> {
  final String id;
  final String serverId;
  final String name;
  final String remotePath;
  final String projectTypeValue;
  final String? sshKeyId;
  final String connectionBehaviorValue;
  final bool notifyOnCommandComplete;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const ProjectRow({
    required this.id,
    required this.serverId,
    required this.name,
    required this.remotePath,
    required this.projectTypeValue,
    this.sshKeyId,
    required this.connectionBehaviorValue,
    required this.notifyOnCommandComplete,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['server_id'] = Variable<String>(serverId);
    map['name'] = Variable<String>(name);
    map['remote_path'] = Variable<String>(remotePath);
    map['project_type_value'] = Variable<String>(projectTypeValue);
    if (!nullToAbsent || sshKeyId != null) {
      map['ssh_key_id'] = Variable<String>(sshKeyId);
    }
    map['connection_behavior_value'] = Variable<String>(
      connectionBehaviorValue,
    );
    map['notify_on_command_complete'] = Variable<bool>(notifyOnCommandComplete);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ProjectsCompanion toCompanion(bool nullToAbsent) {
    return ProjectsCompanion(
      id: Value(id),
      serverId: Value(serverId),
      name: Value(name),
      remotePath: Value(remotePath),
      projectTypeValue: Value(projectTypeValue),
      sshKeyId: sshKeyId == null && nullToAbsent
          ? const Value.absent()
          : Value(sshKeyId),
      connectionBehaviorValue: Value(connectionBehaviorValue),
      notifyOnCommandComplete: Value(notifyOnCommandComplete),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ProjectRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectRow(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String>(json['serverId']),
      name: serializer.fromJson<String>(json['name']),
      remotePath: serializer.fromJson<String>(json['remotePath']),
      projectTypeValue: serializer.fromJson<String>(json['projectTypeValue']),
      sshKeyId: serializer.fromJson<String?>(json['sshKeyId']),
      connectionBehaviorValue: serializer.fromJson<String>(
        json['connectionBehaviorValue'],
      ),
      notifyOnCommandComplete: serializer.fromJson<bool>(
        json['notifyOnCommandComplete'],
      ),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String>(serverId),
      'name': serializer.toJson<String>(name),
      'remotePath': serializer.toJson<String>(remotePath),
      'projectTypeValue': serializer.toJson<String>(projectTypeValue),
      'sshKeyId': serializer.toJson<String?>(sshKeyId),
      'connectionBehaviorValue': serializer.toJson<String>(
        connectionBehaviorValue,
      ),
      'notifyOnCommandComplete': serializer.toJson<bool>(
        notifyOnCommandComplete,
      ),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ProjectRow copyWith({
    String? id,
    String? serverId,
    String? name,
    String? remotePath,
    String? projectTypeValue,
    Value<String?> sshKeyId = const Value.absent(),
    String? connectionBehaviorValue,
    bool? notifyOnCommandComplete,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => ProjectRow(
    id: id ?? this.id,
    serverId: serverId ?? this.serverId,
    name: name ?? this.name,
    remotePath: remotePath ?? this.remotePath,
    projectTypeValue: projectTypeValue ?? this.projectTypeValue,
    sshKeyId: sshKeyId.present ? sshKeyId.value : this.sshKeyId,
    connectionBehaviorValue:
        connectionBehaviorValue ?? this.connectionBehaviorValue,
    notifyOnCommandComplete:
        notifyOnCommandComplete ?? this.notifyOnCommandComplete,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ProjectRow copyWithCompanion(ProjectsCompanion data) {
    return ProjectRow(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      name: data.name.present ? data.name.value : this.name,
      remotePath: data.remotePath.present
          ? data.remotePath.value
          : this.remotePath,
      projectTypeValue: data.projectTypeValue.present
          ? data.projectTypeValue.value
          : this.projectTypeValue,
      sshKeyId: data.sshKeyId.present ? data.sshKeyId.value : this.sshKeyId,
      connectionBehaviorValue: data.connectionBehaviorValue.present
          ? data.connectionBehaviorValue.value
          : this.connectionBehaviorValue,
      notifyOnCommandComplete: data.notifyOnCommandComplete.present
          ? data.notifyOnCommandComplete.value
          : this.notifyOnCommandComplete,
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
    return (StringBuffer('ProjectRow(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('remotePath: $remotePath, ')
          ..write('projectTypeValue: $projectTypeValue, ')
          ..write('sshKeyId: $sshKeyId, ')
          ..write('connectionBehaviorValue: $connectionBehaviorValue, ')
          ..write('notifyOnCommandComplete: $notifyOnCommandComplete, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    name,
    remotePath,
    projectTypeValue,
    sshKeyId,
    connectionBehaviorValue,
    notifyOnCommandComplete,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectRow &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.name == this.name &&
          other.remotePath == this.remotePath &&
          other.projectTypeValue == this.projectTypeValue &&
          other.sshKeyId == this.sshKeyId &&
          other.connectionBehaviorValue == this.connectionBehaviorValue &&
          other.notifyOnCommandComplete == this.notifyOnCommandComplete &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ProjectsCompanion extends UpdateCompanion<ProjectRow> {
  final Value<String> id;
  final Value<String> serverId;
  final Value<String> name;
  final Value<String> remotePath;
  final Value<String> projectTypeValue;
  final Value<String?> sshKeyId;
  final Value<String> connectionBehaviorValue;
  final Value<bool> notifyOnCommandComplete;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ProjectsCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.name = const Value.absent(),
    this.remotePath = const Value.absent(),
    this.projectTypeValue = const Value.absent(),
    this.sshKeyId = const Value.absent(),
    this.connectionBehaviorValue = const Value.absent(),
    this.notifyOnCommandComplete = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectsCompanion.insert({
    required String id,
    required String serverId,
    required String name,
    required String remotePath,
    required String projectTypeValue,
    this.sshKeyId = const Value.absent(),
    required String connectionBehaviorValue,
    this.notifyOnCommandComplete = const Value.absent(),
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       serverId = Value(serverId),
       name = Value(name),
       remotePath = Value(remotePath),
       projectTypeValue = Value(projectTypeValue),
       connectionBehaviorValue = Value(connectionBehaviorValue),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ProjectRow> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? name,
    Expression<String>? remotePath,
    Expression<String>? projectTypeValue,
    Expression<String>? sshKeyId,
    Expression<String>? connectionBehaviorValue,
    Expression<bool>? notifyOnCommandComplete,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (name != null) 'name': name,
      if (remotePath != null) 'remote_path': remotePath,
      if (projectTypeValue != null) 'project_type_value': projectTypeValue,
      if (sshKeyId != null) 'ssh_key_id': sshKeyId,
      if (connectionBehaviorValue != null)
        'connection_behavior_value': connectionBehaviorValue,
      if (notifyOnCommandComplete != null)
        'notify_on_command_complete': notifyOnCommandComplete,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? serverId,
    Value<String>? name,
    Value<String>? remotePath,
    Value<String>? projectTypeValue,
    Value<String?>? sshKeyId,
    Value<String>? connectionBehaviorValue,
    Value<bool>? notifyOnCommandComplete,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ProjectsCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      name: name ?? this.name,
      remotePath: remotePath ?? this.remotePath,
      projectTypeValue: projectTypeValue ?? this.projectTypeValue,
      sshKeyId: sshKeyId ?? this.sshKeyId,
      connectionBehaviorValue:
          connectionBehaviorValue ?? this.connectionBehaviorValue,
      notifyOnCommandComplete:
          notifyOnCommandComplete ?? this.notifyOnCommandComplete,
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
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (remotePath.present) {
      map['remote_path'] = Variable<String>(remotePath.value);
    }
    if (projectTypeValue.present) {
      map['project_type_value'] = Variable<String>(projectTypeValue.value);
    }
    if (sshKeyId.present) {
      map['ssh_key_id'] = Variable<String>(sshKeyId.value);
    }
    if (connectionBehaviorValue.present) {
      map['connection_behavior_value'] = Variable<String>(
        connectionBehaviorValue.value,
      );
    }
    if (notifyOnCommandComplete.present) {
      map['notify_on_command_complete'] = Variable<bool>(
        notifyOnCommandComplete.value,
      );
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
    return (StringBuffer('ProjectsCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('remotePath: $remotePath, ')
          ..write('projectTypeValue: $projectTypeValue, ')
          ..write('sshKeyId: $sshKeyId, ')
          ..write('connectionBehaviorValue: $connectionBehaviorValue, ')
          ..write('notifyOnCommandComplete: $notifyOnCommandComplete, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectNotesTable extends ProjectNotes
    with TableInfo<$ProjectNotesTable, ProjectNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  List<GeneratedColumn> get $columns => [projectId, content, updatedAtEpochMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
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
  Set<GeneratedColumn> get $primaryKey => {projectId};
  @override
  ProjectNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectNoteRow(
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      updatedAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_epoch_ms'],
      )!,
    );
  }

  @override
  $ProjectNotesTable createAlias(String alias) {
    return $ProjectNotesTable(attachedDatabase, alias);
  }
}

class ProjectNoteRow extends DataClass implements Insertable<ProjectNoteRow> {
  final String projectId;
  final String content;
  final int updatedAtEpochMs;
  const ProjectNoteRow({
    required this.projectId,
    required this.content,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['project_id'] = Variable<String>(projectId);
    map['content'] = Variable<String>(content);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ProjectNotesCompanion toCompanion(bool nullToAbsent) {
    return ProjectNotesCompanion(
      projectId: Value(projectId),
      content: Value(content),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ProjectNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectNoteRow(
      projectId: serializer.fromJson<String>(json['projectId']),
      content: serializer.fromJson<String>(json['content']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'projectId': serializer.toJson<String>(projectId),
      'content': serializer.toJson<String>(content),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ProjectNoteRow copyWith({
    String? projectId,
    String? content,
    int? updatedAtEpochMs,
  }) => ProjectNoteRow(
    projectId: projectId ?? this.projectId,
    content: content ?? this.content,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ProjectNoteRow copyWithCompanion(ProjectNotesCompanion data) {
    return ProjectNoteRow(
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      content: data.content.present ? data.content.value : this.content,
      updatedAtEpochMs: data.updatedAtEpochMs.present
          ? data.updatedAtEpochMs.value
          : this.updatedAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectNoteRow(')
          ..write('projectId: $projectId, ')
          ..write('content: $content, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(projectId, content, updatedAtEpochMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectNoteRow &&
          other.projectId == this.projectId &&
          other.content == this.content &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ProjectNotesCompanion extends UpdateCompanion<ProjectNoteRow> {
  final Value<String> projectId;
  final Value<String> content;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ProjectNotesCompanion({
    this.projectId = const Value.absent(),
    this.content = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectNotesCompanion.insert({
    required String projectId,
    this.content = const Value.absent(),
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : projectId = Value(projectId),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ProjectNoteRow> custom({
    Expression<String>? projectId,
    Expression<String>? content,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (projectId != null) 'project_id': projectId,
      if (content != null) 'content': content,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectNotesCompanion copyWith({
    Value<String>? projectId,
    Value<String>? content,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ProjectNotesCompanion(
      projectId: projectId ?? this.projectId,
      content: content ?? this.content,
      updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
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
    return (StringBuffer('ProjectNotesCompanion(')
          ..write('projectId: $projectId, ')
          ..write('content: $content, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectShortcutGroupsTable extends ProjectShortcutGroups
    with TableInfo<$ProjectShortcutGroupsTable, ProjectShortcutGroupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectShortcutGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    projectId,
    name,
    sortOrder,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_shortcut_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectShortcutGroupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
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
  ProjectShortcutGroupRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectShortcutGroupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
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
  $ProjectShortcutGroupsTable createAlias(String alias) {
    return $ProjectShortcutGroupsTable(attachedDatabase, alias);
  }
}

class ProjectShortcutGroupRow extends DataClass
    implements Insertable<ProjectShortcutGroupRow> {
  final String id;
  final String projectId;
  final String name;
  final int sortOrder;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const ProjectShortcutGroupRow({
    required this.id,
    required this.projectId,
    required this.name,
    required this.sortOrder,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ProjectShortcutGroupsCompanion toCompanion(bool nullToAbsent) {
    return ProjectShortcutGroupsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      name: Value(name),
      sortOrder: Value(sortOrder),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ProjectShortcutGroupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectShortcutGroupRow(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ProjectShortcutGroupRow copyWith({
    String? id,
    String? projectId,
    String? name,
    int? sortOrder,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => ProjectShortcutGroupRow(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ProjectShortcutGroupRow copyWithCompanion(
    ProjectShortcutGroupsCompanion data,
  ) {
    return ProjectShortcutGroupRow(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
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
    return (StringBuffer('ProjectShortcutGroupRow(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    name,
    sortOrder,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectShortcutGroupRow &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ProjectShortcutGroupsCompanion
    extends UpdateCompanion<ProjectShortcutGroupRow> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ProjectShortcutGroupsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectShortcutGroupsCompanion.insert({
    required String id,
    required String projectId,
    required String name,
    required int sortOrder,
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       name = Value(name),
       sortOrder = Value(sortOrder),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ProjectShortcutGroupRow> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectShortcutGroupsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ProjectShortcutGroupsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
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
    return (StringBuffer('ProjectShortcutGroupsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectShortcutsTable extends ProjectShortcuts
    with TableInfo<$ProjectShortcutsTable, ProjectShortcutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectShortcutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES project_shortcut_groups (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _commandMeta = const VerificationMeta(
    'command',
  );
  @override
  late final GeneratedColumn<String> command = GeneratedColumn<String>(
    'command',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    projectId,
    groupId,
    name,
    command,
    isFavorite,
    sortOrder,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_shortcuts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectShortcutRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('command')) {
      context.handle(
        _commandMeta,
        command.isAcceptableOrUnknown(data['command']!, _commandMeta),
      );
    } else if (isInserting) {
      context.missing(_commandMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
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
  ProjectShortcutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectShortcutRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      command: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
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
  $ProjectShortcutsTable createAlias(String alias) {
    return $ProjectShortcutsTable(attachedDatabase, alias);
  }
}

class ProjectShortcutRow extends DataClass
    implements Insertable<ProjectShortcutRow> {
  final String id;
  final String projectId;
  final String groupId;
  final String name;
  final String command;
  final bool isFavorite;
  final int sortOrder;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const ProjectShortcutRow({
    required this.id,
    required this.projectId,
    required this.groupId,
    required this.name,
    required this.command,
    required this.isFavorite,
    required this.sortOrder,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['group_id'] = Variable<String>(groupId);
    map['name'] = Variable<String>(name);
    map['command'] = Variable<String>(command);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ProjectShortcutsCompanion toCompanion(bool nullToAbsent) {
    return ProjectShortcutsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      groupId: Value(groupId),
      name: Value(name),
      command: Value(command),
      isFavorite: Value(isFavorite),
      sortOrder: Value(sortOrder),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ProjectShortcutRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectShortcutRow(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      name: serializer.fromJson<String>(json['name']),
      command: serializer.fromJson<String>(json['command']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'groupId': serializer.toJson<String>(groupId),
      'name': serializer.toJson<String>(name),
      'command': serializer.toJson<String>(command),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ProjectShortcutRow copyWith({
    String? id,
    String? projectId,
    String? groupId,
    String? name,
    String? command,
    bool? isFavorite,
    int? sortOrder,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => ProjectShortcutRow(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    groupId: groupId ?? this.groupId,
    name: name ?? this.name,
    command: command ?? this.command,
    isFavorite: isFavorite ?? this.isFavorite,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ProjectShortcutRow copyWithCompanion(ProjectShortcutsCompanion data) {
    return ProjectShortcutRow(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      name: data.name.present ? data.name.value : this.name,
      command: data.command.present ? data.command.value : this.command,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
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
    return (StringBuffer('ProjectShortcutRow(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('groupId: $groupId, ')
          ..write('name: $name, ')
          ..write('command: $command, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    groupId,
    name,
    command,
    isFavorite,
    sortOrder,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectShortcutRow &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.groupId == this.groupId &&
          other.name == this.name &&
          other.command == this.command &&
          other.isFavorite == this.isFavorite &&
          other.sortOrder == this.sortOrder &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ProjectShortcutsCompanion extends UpdateCompanion<ProjectShortcutRow> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> groupId;
  final Value<String> name;
  final Value<String> command;
  final Value<bool> isFavorite;
  final Value<int> sortOrder;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ProjectShortcutsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.name = const Value.absent(),
    this.command = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectShortcutsCompanion.insert({
    required String id,
    required String projectId,
    required String groupId,
    required String name,
    required String command,
    this.isFavorite = const Value.absent(),
    required int sortOrder,
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       groupId = Value(groupId),
       name = Value(name),
       command = Value(command),
       sortOrder = Value(sortOrder),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ProjectShortcutRow> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? groupId,
    Expression<String>? name,
    Expression<String>? command,
    Expression<bool>? isFavorite,
    Expression<int>? sortOrder,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (groupId != null) 'group_id': groupId,
      if (name != null) 'name': name,
      if (command != null) 'command': command,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectShortcutsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? groupId,
    Value<String>? name,
    Value<String>? command,
    Value<bool>? isFavorite,
    Value<int>? sortOrder,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ProjectShortcutsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      groupId: groupId ?? this.groupId,
      name: name ?? this.name,
      command: command ?? this.command,
      isFavorite: isFavorite ?? this.isFavorite,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (command.present) {
      map['command'] = Variable<String>(command.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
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
    return (StringBuffer('ProjectShortcutsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('groupId: $groupId, ')
          ..write('name: $name, ')
          ..write('command: $command, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectTemplatesTable extends ProjectTemplates
    with TableInfo<$ProjectTemplatesTable, ProjectTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectTemplatesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _projectTypeValueMeta = const VerificationMeta(
    'projectTypeValue',
  );
  @override
  late final GeneratedColumn<String> projectTypeValue = GeneratedColumn<String>(
    'project_type_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    projectTypeValue,
    description,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectTemplateRow> instance, {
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
    if (data.containsKey('project_type_value')) {
      context.handle(
        _projectTypeValueMeta,
        projectTypeValue.isAcceptableOrUnknown(
          data['project_type_value']!,
          _projectTypeValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_projectTypeValueMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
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
  ProjectTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectTemplateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      projectTypeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_type_value'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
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
  $ProjectTemplatesTable createAlias(String alias) {
    return $ProjectTemplatesTable(attachedDatabase, alias);
  }
}

class ProjectTemplateRow extends DataClass
    implements Insertable<ProjectTemplateRow> {
  final String id;
  final String name;
  final String projectTypeValue;
  final String description;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const ProjectTemplateRow({
    required this.id,
    required this.name,
    required this.projectTypeValue,
    required this.description,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['project_type_value'] = Variable<String>(projectTypeValue);
    map['description'] = Variable<String>(description);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  ProjectTemplatesCompanion toCompanion(bool nullToAbsent) {
    return ProjectTemplatesCompanion(
      id: Value(id),
      name: Value(name),
      projectTypeValue: Value(projectTypeValue),
      description: Value(description),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory ProjectTemplateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectTemplateRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      projectTypeValue: serializer.fromJson<String>(json['projectTypeValue']),
      description: serializer.fromJson<String>(json['description']),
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
      'projectTypeValue': serializer.toJson<String>(projectTypeValue),
      'description': serializer.toJson<String>(description),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  ProjectTemplateRow copyWith({
    String? id,
    String? name,
    String? projectTypeValue,
    String? description,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => ProjectTemplateRow(
    id: id ?? this.id,
    name: name ?? this.name,
    projectTypeValue: projectTypeValue ?? this.projectTypeValue,
    description: description ?? this.description,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  ProjectTemplateRow copyWithCompanion(ProjectTemplatesCompanion data) {
    return ProjectTemplateRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      projectTypeValue: data.projectTypeValue.present
          ? data.projectTypeValue.value
          : this.projectTypeValue,
      description: data.description.present
          ? data.description.value
          : this.description,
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
    return (StringBuffer('ProjectTemplateRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('projectTypeValue: $projectTypeValue, ')
          ..write('description: $description, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    projectTypeValue,
    description,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectTemplateRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.projectTypeValue == this.projectTypeValue &&
          other.description == this.description &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class ProjectTemplatesCompanion extends UpdateCompanion<ProjectTemplateRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> projectTypeValue;
  final Value<String> description;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const ProjectTemplatesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.projectTypeValue = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectTemplatesCompanion.insert({
    required String id,
    required String name,
    required String projectTypeValue,
    this.description = const Value.absent(),
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       projectTypeValue = Value(projectTypeValue),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<ProjectTemplateRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? projectTypeValue,
    Expression<String>? description,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (projectTypeValue != null) 'project_type_value': projectTypeValue,
      if (description != null) 'description': description,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectTemplatesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? projectTypeValue,
    Value<String>? description,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return ProjectTemplatesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      projectTypeValue: projectTypeValue ?? this.projectTypeValue,
      description: description ?? this.description,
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
    if (projectTypeValue.present) {
      map['project_type_value'] = Variable<String>(projectTypeValue.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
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
    return (StringBuffer('ProjectTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('projectTypeValue: $projectTypeValue, ')
          ..write('description: $description, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplateShortcutGroupsTable extends TemplateShortcutGroups
    with TableInfo<$TemplateShortcutGroupsTable, TemplateShortcutGroupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateShortcutGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES project_templates (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, templateId, name, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'template_shortcut_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateShortcutGroupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateShortcutGroupRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateShortcutGroupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TemplateShortcutGroupsTable createAlias(String alias) {
    return $TemplateShortcutGroupsTable(attachedDatabase, alias);
  }
}

class TemplateShortcutGroupRow extends DataClass
    implements Insertable<TemplateShortcutGroupRow> {
  final String id;
  final String templateId;
  final String name;
  final int sortOrder;
  const TemplateShortcutGroupRow({
    required this.id,
    required this.templateId,
    required this.name,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_id'] = Variable<String>(templateId);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TemplateShortcutGroupsCompanion toCompanion(bool nullToAbsent) {
    return TemplateShortcutGroupsCompanion(
      id: Value(id),
      templateId: Value(templateId),
      name: Value(name),
      sortOrder: Value(sortOrder),
    );
  }

  factory TemplateShortcutGroupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateShortcutGroupRow(
      id: serializer.fromJson<String>(json['id']),
      templateId: serializer.fromJson<String>(json['templateId']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateId': serializer.toJson<String>(templateId),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TemplateShortcutGroupRow copyWith({
    String? id,
    String? templateId,
    String? name,
    int? sortOrder,
  }) => TemplateShortcutGroupRow(
    id: id ?? this.id,
    templateId: templateId ?? this.templateId,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TemplateShortcutGroupRow copyWithCompanion(
    TemplateShortcutGroupsCompanion data,
  ) {
    return TemplateShortcutGroupRow(
      id: data.id.present ? data.id.value : this.id,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateShortcutGroupRow(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, templateId, name, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateShortcutGroupRow &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder);
}

class TemplateShortcutGroupsCompanion
    extends UpdateCompanion<TemplateShortcutGroupRow> {
  final Value<String> id;
  final Value<String> templateId;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const TemplateShortcutGroupsCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplateShortcutGroupsCompanion.insert({
    required String id,
    required String templateId,
    required String name,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateId = Value(templateId),
       name = Value(name),
       sortOrder = Value(sortOrder);
  static Insertable<TemplateShortcutGroupRow> custom({
    Expression<String>? id,
    Expression<String>? templateId,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplateShortcutGroupsCompanion copyWith({
    Value<String>? id,
    Value<String>? templateId,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return TemplateShortcutGroupsCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateShortcutGroupsCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplateShortcutsTable extends TemplateShortcuts
    with TableInfo<$TemplateShortcutsTable, TemplateShortcutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateShortcutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES project_templates (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES template_shortcut_groups (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _commandMeta = const VerificationMeta(
    'command',
  );
  @override
  late final GeneratedColumn<String> command = GeneratedColumn<String>(
    'command',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateId,
    groupId,
    name,
    command,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'template_shortcuts';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateShortcutRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('command')) {
      context.handle(
        _commandMeta,
        command.isAcceptableOrUnknown(data['command']!, _commandMeta),
      );
    } else if (isInserting) {
      context.missing(_commandMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateShortcutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateShortcutRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      command: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TemplateShortcutsTable createAlias(String alias) {
    return $TemplateShortcutsTable(attachedDatabase, alias);
  }
}

class TemplateShortcutRow extends DataClass
    implements Insertable<TemplateShortcutRow> {
  final String id;
  final String templateId;
  final String groupId;
  final String name;
  final String command;
  final int sortOrder;
  const TemplateShortcutRow({
    required this.id,
    required this.templateId,
    required this.groupId,
    required this.name,
    required this.command,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_id'] = Variable<String>(templateId);
    map['group_id'] = Variable<String>(groupId);
    map['name'] = Variable<String>(name);
    map['command'] = Variable<String>(command);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TemplateShortcutsCompanion toCompanion(bool nullToAbsent) {
    return TemplateShortcutsCompanion(
      id: Value(id),
      templateId: Value(templateId),
      groupId: Value(groupId),
      name: Value(name),
      command: Value(command),
      sortOrder: Value(sortOrder),
    );
  }

  factory TemplateShortcutRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateShortcutRow(
      id: serializer.fromJson<String>(json['id']),
      templateId: serializer.fromJson<String>(json['templateId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      name: serializer.fromJson<String>(json['name']),
      command: serializer.fromJson<String>(json['command']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateId': serializer.toJson<String>(templateId),
      'groupId': serializer.toJson<String>(groupId),
      'name': serializer.toJson<String>(name),
      'command': serializer.toJson<String>(command),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TemplateShortcutRow copyWith({
    String? id,
    String? templateId,
    String? groupId,
    String? name,
    String? command,
    int? sortOrder,
  }) => TemplateShortcutRow(
    id: id ?? this.id,
    templateId: templateId ?? this.templateId,
    groupId: groupId ?? this.groupId,
    name: name ?? this.name,
    command: command ?? this.command,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TemplateShortcutRow copyWithCompanion(TemplateShortcutsCompanion data) {
    return TemplateShortcutRow(
      id: data.id.present ? data.id.value : this.id,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      name: data.name.present ? data.name.value : this.name,
      command: data.command.present ? data.command.value : this.command,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateShortcutRow(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('groupId: $groupId, ')
          ..write('name: $name, ')
          ..write('command: $command, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, templateId, groupId, name, command, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateShortcutRow &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.groupId == this.groupId &&
          other.name == this.name &&
          other.command == this.command &&
          other.sortOrder == this.sortOrder);
}

class TemplateShortcutsCompanion extends UpdateCompanion<TemplateShortcutRow> {
  final Value<String> id;
  final Value<String> templateId;
  final Value<String> groupId;
  final Value<String> name;
  final Value<String> command;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const TemplateShortcutsCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.name = const Value.absent(),
    this.command = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplateShortcutsCompanion.insert({
    required String id,
    required String templateId,
    required String groupId,
    required String name,
    required String command,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateId = Value(templateId),
       groupId = Value(groupId),
       name = Value(name),
       command = Value(command),
       sortOrder = Value(sortOrder);
  static Insertable<TemplateShortcutRow> custom({
    Expression<String>? id,
    Expression<String>? templateId,
    Expression<String>? groupId,
    Expression<String>? name,
    Expression<String>? command,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (groupId != null) 'group_id': groupId,
      if (name != null) 'name': name,
      if (command != null) 'command': command,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplateShortcutsCompanion copyWith({
    Value<String>? id,
    Value<String>? templateId,
    Value<String>? groupId,
    Value<String>? name,
    Value<String>? command,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return TemplateShortcutsCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      groupId: groupId ?? this.groupId,
      name: name ?? this.name,
      command: command ?? this.command,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (command.present) {
      map['command'] = Variable<String>(command.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateShortcutsCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('groupId: $groupId, ')
          ..write('name: $name, ')
          ..write('command: $command, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TerminalTabsTable extends TerminalTabs
    with TableInfo<$TerminalTabsTable, TerminalTabRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TerminalTabsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentPathMeta = const VerificationMeta(
    'currentPath',
  );
  @override
  late final GeneratedColumn<String> currentPath = GeneratedColumn<String>(
    'current_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fontSizeMeta = const VerificationMeta(
    'fontSize',
  );
  @override
  late final GeneratedColumn<double> fontSize = GeneratedColumn<double>(
    'font_size',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxScrollbackLinesMeta =
      const VerificationMeta('maxScrollbackLines');
  @override
  late final GeneratedColumn<int> maxScrollbackLines = GeneratedColumn<int>(
    'max_scrollback_lines',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    projectId,
    name,
    sortOrder,
    currentPath,
    fontSize,
    maxScrollbackLines,
    isActive,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'terminal_tabs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TerminalTabRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('current_path')) {
      context.handle(
        _currentPathMeta,
        currentPath.isAcceptableOrUnknown(
          data['current_path']!,
          _currentPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentPathMeta);
    }
    if (data.containsKey('font_size')) {
      context.handle(
        _fontSizeMeta,
        fontSize.isAcceptableOrUnknown(data['font_size']!, _fontSizeMeta),
      );
    }
    if (data.containsKey('max_scrollback_lines')) {
      context.handle(
        _maxScrollbackLinesMeta,
        maxScrollbackLines.isAcceptableOrUnknown(
          data['max_scrollback_lines']!,
          _maxScrollbackLinesMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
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
  TerminalTabRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TerminalTabRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      currentPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_path'],
      )!,
      fontSize: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}font_size'],
      ),
      maxScrollbackLines: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_scrollback_lines'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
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
  $TerminalTabsTable createAlias(String alias) {
    return $TerminalTabsTable(attachedDatabase, alias);
  }
}

class TerminalTabRow extends DataClass implements Insertable<TerminalTabRow> {
  final String id;
  final String projectId;
  final String name;
  final int sortOrder;
  final String currentPath;
  final double? fontSize;
  final int? maxScrollbackLines;
  final bool isActive;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const TerminalTabRow({
    required this.id,
    required this.projectId,
    required this.name,
    required this.sortOrder,
    required this.currentPath,
    this.fontSize,
    this.maxScrollbackLines,
    required this.isActive,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    map['current_path'] = Variable<String>(currentPath);
    if (!nullToAbsent || fontSize != null) {
      map['font_size'] = Variable<double>(fontSize);
    }
    if (!nullToAbsent || maxScrollbackLines != null) {
      map['max_scrollback_lines'] = Variable<int>(maxScrollbackLines);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  TerminalTabsCompanion toCompanion(bool nullToAbsent) {
    return TerminalTabsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      name: Value(name),
      sortOrder: Value(sortOrder),
      currentPath: Value(currentPath),
      fontSize: fontSize == null && nullToAbsent
          ? const Value.absent()
          : Value(fontSize),
      maxScrollbackLines: maxScrollbackLines == null && nullToAbsent
          ? const Value.absent()
          : Value(maxScrollbackLines),
      isActive: Value(isActive),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory TerminalTabRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TerminalTabRow(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      currentPath: serializer.fromJson<String>(json['currentPath']),
      fontSize: serializer.fromJson<double?>(json['fontSize']),
      maxScrollbackLines: serializer.fromJson<int?>(json['maxScrollbackLines']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'currentPath': serializer.toJson<String>(currentPath),
      'fontSize': serializer.toJson<double?>(fontSize),
      'maxScrollbackLines': serializer.toJson<int?>(maxScrollbackLines),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  TerminalTabRow copyWith({
    String? id,
    String? projectId,
    String? name,
    int? sortOrder,
    String? currentPath,
    Value<double?> fontSize = const Value.absent(),
    Value<int?> maxScrollbackLines = const Value.absent(),
    bool? isActive,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => TerminalTabRow(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
    currentPath: currentPath ?? this.currentPath,
    fontSize: fontSize.present ? fontSize.value : this.fontSize,
    maxScrollbackLines: maxScrollbackLines.present
        ? maxScrollbackLines.value
        : this.maxScrollbackLines,
    isActive: isActive ?? this.isActive,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  TerminalTabRow copyWithCompanion(TerminalTabsCompanion data) {
    return TerminalTabRow(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      currentPath: data.currentPath.present
          ? data.currentPath.value
          : this.currentPath,
      fontSize: data.fontSize.present ? data.fontSize.value : this.fontSize,
      maxScrollbackLines: data.maxScrollbackLines.present
          ? data.maxScrollbackLines.value
          : this.maxScrollbackLines,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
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
    return (StringBuffer('TerminalTabRow(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('currentPath: $currentPath, ')
          ..write('fontSize: $fontSize, ')
          ..write('maxScrollbackLines: $maxScrollbackLines, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    name,
    sortOrder,
    currentPath,
    fontSize,
    maxScrollbackLines,
    isActive,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalTabRow &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.currentPath == this.currentPath &&
          other.fontSize == this.fontSize &&
          other.maxScrollbackLines == this.maxScrollbackLines &&
          other.isActive == this.isActive &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class TerminalTabsCompanion extends UpdateCompanion<TerminalTabRow> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<String> currentPath;
  final Value<double?> fontSize;
  final Value<int?> maxScrollbackLines;
  final Value<bool> isActive;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const TerminalTabsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.currentPath = const Value.absent(),
    this.fontSize = const Value.absent(),
    this.maxScrollbackLines = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TerminalTabsCompanion.insert({
    required String id,
    required String projectId,
    required String name,
    required int sortOrder,
    required String currentPath,
    this.fontSize = const Value.absent(),
    this.maxScrollbackLines = const Value.absent(),
    this.isActive = const Value.absent(),
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       name = Value(name),
       sortOrder = Value(sortOrder),
       currentPath = Value(currentPath),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<TerminalTabRow> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<String>? currentPath,
    Expression<double>? fontSize,
    Expression<int>? maxScrollbackLines,
    Expression<bool>? isActive,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (currentPath != null) 'current_path': currentPath,
      if (fontSize != null) 'font_size': fontSize,
      if (maxScrollbackLines != null)
        'max_scrollback_lines': maxScrollbackLines,
      if (isActive != null) 'is_active': isActive,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TerminalTabsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<String>? currentPath,
    Value<double?>? fontSize,
    Value<int?>? maxScrollbackLines,
    Value<bool>? isActive,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return TerminalTabsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      currentPath: currentPath ?? this.currentPath,
      fontSize: fontSize ?? this.fontSize,
      maxScrollbackLines: maxScrollbackLines ?? this.maxScrollbackLines,
      isActive: isActive ?? this.isActive,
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
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (currentPath.present) {
      map['current_path'] = Variable<String>(currentPath.value);
    }
    if (fontSize.present) {
      map['font_size'] = Variable<double>(fontSize.value);
    }
    if (maxScrollbackLines.present) {
      map['max_scrollback_lines'] = Variable<int>(maxScrollbackLines.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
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
    return (StringBuffer('TerminalTabsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('currentPath: $currentPath, ')
          ..write('fontSize: $fontSize, ')
          ..write('maxScrollbackLines: $maxScrollbackLines, ')
          ..write('isActive: $isActive, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlobalShortcutGroupsTable extends GlobalShortcutGroups
    with TableInfo<$GlobalShortcutGroupsTable, GlobalShortcutGroupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlobalShortcutGroupsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    sortOrder,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'global_shortcut_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<GlobalShortcutGroupRow> instance, {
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
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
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
  GlobalShortcutGroupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GlobalShortcutGroupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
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
  $GlobalShortcutGroupsTable createAlias(String alias) {
    return $GlobalShortcutGroupsTable(attachedDatabase, alias);
  }
}

class GlobalShortcutGroupRow extends DataClass
    implements Insertable<GlobalShortcutGroupRow> {
  final String id;
  final String name;
  final int sortOrder;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const GlobalShortcutGroupRow({
    required this.id,
    required this.name,
    required this.sortOrder,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  GlobalShortcutGroupsCompanion toCompanion(bool nullToAbsent) {
    return GlobalShortcutGroupsCompanion(
      id: Value(id),
      name: Value(name),
      sortOrder: Value(sortOrder),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory GlobalShortcutGroupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GlobalShortcutGroupRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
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
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  GlobalShortcutGroupRow copyWith({
    String? id,
    String? name,
    int? sortOrder,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => GlobalShortcutGroupRow(
    id: id ?? this.id,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  GlobalShortcutGroupRow copyWithCompanion(GlobalShortcutGroupsCompanion data) {
    return GlobalShortcutGroupRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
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
    return (StringBuffer('GlobalShortcutGroupRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, sortOrder, createdAtEpochMs, updatedAtEpochMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GlobalShortcutGroupRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class GlobalShortcutGroupsCompanion
    extends UpdateCompanion<GlobalShortcutGroupRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const GlobalShortcutGroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlobalShortcutGroupsCompanion.insert({
    required String id,
    required String name,
    required int sortOrder,
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       sortOrder = Value(sortOrder),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<GlobalShortcutGroupRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlobalShortcutGroupsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return GlobalShortcutGroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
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
    return (StringBuffer('GlobalShortcutGroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlobalShortcutsTable extends GlobalShortcuts
    with TableInfo<$GlobalShortcutsTable, GlobalShortcutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlobalShortcutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES global_shortcut_groups (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _commandMeta = const VerificationMeta(
    'command',
  );
  @override
  late final GeneratedColumn<String> command = GeneratedColumn<String>(
    'command',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    groupId,
    name,
    command,
    isFavorite,
    sortOrder,
    createdAtEpochMs,
    updatedAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'global_shortcuts';
  @override
  VerificationContext validateIntegrity(
    Insertable<GlobalShortcutRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('command')) {
      context.handle(
        _commandMeta,
        command.isAcceptableOrUnknown(data['command']!, _commandMeta),
      );
    } else if (isInserting) {
      context.missing(_commandMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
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
  GlobalShortcutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GlobalShortcutRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      command: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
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
  $GlobalShortcutsTable createAlias(String alias) {
    return $GlobalShortcutsTable(attachedDatabase, alias);
  }
}

class GlobalShortcutRow extends DataClass
    implements Insertable<GlobalShortcutRow> {
  final String id;
  final String groupId;
  final String name;
  final String command;
  final bool isFavorite;
  final int sortOrder;
  final int createdAtEpochMs;
  final int updatedAtEpochMs;
  const GlobalShortcutRow({
    required this.id,
    required this.groupId,
    required this.name,
    required this.command,
    required this.isFavorite,
    required this.sortOrder,
    required this.createdAtEpochMs,
    required this.updatedAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['name'] = Variable<String>(name);
    map['command'] = Variable<String>(command);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    map['updated_at_epoch_ms'] = Variable<int>(updatedAtEpochMs);
    return map;
  }

  GlobalShortcutsCompanion toCompanion(bool nullToAbsent) {
    return GlobalShortcutsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      name: Value(name),
      command: Value(command),
      isFavorite: Value(isFavorite),
      sortOrder: Value(sortOrder),
      createdAtEpochMs: Value(createdAtEpochMs),
      updatedAtEpochMs: Value(updatedAtEpochMs),
    );
  }

  factory GlobalShortcutRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GlobalShortcutRow(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      name: serializer.fromJson<String>(json['name']),
      command: serializer.fromJson<String>(json['command']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
      updatedAtEpochMs: serializer.fromJson<int>(json['updatedAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'name': serializer.toJson<String>(name),
      'command': serializer.toJson<String>(command),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
      'updatedAtEpochMs': serializer.toJson<int>(updatedAtEpochMs),
    };
  }

  GlobalShortcutRow copyWith({
    String? id,
    String? groupId,
    String? name,
    String? command,
    bool? isFavorite,
    int? sortOrder,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) => GlobalShortcutRow(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    name: name ?? this.name,
    command: command ?? this.command,
    isFavorite: isFavorite ?? this.isFavorite,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
    updatedAtEpochMs: updatedAtEpochMs ?? this.updatedAtEpochMs,
  );
  GlobalShortcutRow copyWithCompanion(GlobalShortcutsCompanion data) {
    return GlobalShortcutRow(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      name: data.name.present ? data.name.value : this.name,
      command: data.command.present ? data.command.value : this.command,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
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
    return (StringBuffer('GlobalShortcutRow(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('name: $name, ')
          ..write('command: $command, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    name,
    command,
    isFavorite,
    sortOrder,
    createdAtEpochMs,
    updatedAtEpochMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GlobalShortcutRow &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.name == this.name &&
          other.command == this.command &&
          other.isFavorite == this.isFavorite &&
          other.sortOrder == this.sortOrder &&
          other.createdAtEpochMs == this.createdAtEpochMs &&
          other.updatedAtEpochMs == this.updatedAtEpochMs);
}

class GlobalShortcutsCompanion extends UpdateCompanion<GlobalShortcutRow> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String> name;
  final Value<String> command;
  final Value<bool> isFavorite;
  final Value<int> sortOrder;
  final Value<int> createdAtEpochMs;
  final Value<int> updatedAtEpochMs;
  final Value<int> rowid;
  const GlobalShortcutsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.name = const Value.absent(),
    this.command = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.updatedAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlobalShortcutsCompanion.insert({
    required String id,
    required String groupId,
    required String name,
    required String command,
    this.isFavorite = const Value.absent(),
    required int sortOrder,
    required int createdAtEpochMs,
    required int updatedAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       name = Value(name),
       command = Value(command),
       sortOrder = Value(sortOrder),
       createdAtEpochMs = Value(createdAtEpochMs),
       updatedAtEpochMs = Value(updatedAtEpochMs);
  static Insertable<GlobalShortcutRow> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? name,
    Expression<String>? command,
    Expression<bool>? isFavorite,
    Expression<int>? sortOrder,
    Expression<int>? createdAtEpochMs,
    Expression<int>? updatedAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (name != null) 'name': name,
      if (command != null) 'command': command,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (updatedAtEpochMs != null) 'updated_at_epoch_ms': updatedAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlobalShortcutsCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<String>? name,
    Value<String>? command,
    Value<bool>? isFavorite,
    Value<int>? sortOrder,
    Value<int>? createdAtEpochMs,
    Value<int>? updatedAtEpochMs,
    Value<int>? rowid,
  }) {
    return GlobalShortcutsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      name: name ?? this.name,
      command: command ?? this.command,
      isFavorite: isFavorite ?? this.isFavorite,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (command.present) {
      map['command'] = Variable<String>(command.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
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
    return (StringBuffer('GlobalShortcutsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('name: $name, ')
          ..write('command: $command, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtEpochMs: $createdAtEpochMs, ')
          ..write('updatedAtEpochMs: $updatedAtEpochMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectCommandHistoryEntriesTable extends ProjectCommandHistoryEntries
    with
        TableInfo<
          $ProjectCommandHistoryEntriesTable,
          ProjectCommandHistoryRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectCommandHistoryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _commandMeta = const VerificationMeta(
    'command',
  );
  @override
  late final GeneratedColumn<String> command = GeneratedColumn<String>(
    'command',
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
    projectId,
    command,
    createdAtEpochMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_command_history_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectCommandHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('command')) {
      context.handle(
        _commandMeta,
        command.isAcceptableOrUnknown(data['command']!, _commandMeta),
      );
    } else if (isInserting) {
      context.missing(_commandMeta);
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
  ProjectCommandHistoryRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectCommandHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      command: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command'],
      )!,
      createdAtEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch_ms'],
      )!,
    );
  }

  @override
  $ProjectCommandHistoryEntriesTable createAlias(String alias) {
    return $ProjectCommandHistoryEntriesTable(attachedDatabase, alias);
  }
}

class ProjectCommandHistoryRow extends DataClass
    implements Insertable<ProjectCommandHistoryRow> {
  final String id;
  final String projectId;
  final String command;
  final int createdAtEpochMs;
  const ProjectCommandHistoryRow({
    required this.id,
    required this.projectId,
    required this.command,
    required this.createdAtEpochMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['command'] = Variable<String>(command);
    map['created_at_epoch_ms'] = Variable<int>(createdAtEpochMs);
    return map;
  }

  ProjectCommandHistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return ProjectCommandHistoryEntriesCompanion(
      id: Value(id),
      projectId: Value(projectId),
      command: Value(command),
      createdAtEpochMs: Value(createdAtEpochMs),
    );
  }

  factory ProjectCommandHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectCommandHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      command: serializer.fromJson<String>(json['command']),
      createdAtEpochMs: serializer.fromJson<int>(json['createdAtEpochMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'command': serializer.toJson<String>(command),
      'createdAtEpochMs': serializer.toJson<int>(createdAtEpochMs),
    };
  }

  ProjectCommandHistoryRow copyWith({
    String? id,
    String? projectId,
    String? command,
    int? createdAtEpochMs,
  }) => ProjectCommandHistoryRow(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    command: command ?? this.command,
    createdAtEpochMs: createdAtEpochMs ?? this.createdAtEpochMs,
  );
  ProjectCommandHistoryRow copyWithCompanion(
    ProjectCommandHistoryEntriesCompanion data,
  ) {
    return ProjectCommandHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      command: data.command.present ? data.command.value : this.command,
      createdAtEpochMs: data.createdAtEpochMs.present
          ? data.createdAtEpochMs.value
          : this.createdAtEpochMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectCommandHistoryRow(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('command: $command, ')
          ..write('createdAtEpochMs: $createdAtEpochMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, projectId, command, createdAtEpochMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectCommandHistoryRow &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.command == this.command &&
          other.createdAtEpochMs == this.createdAtEpochMs);
}

class ProjectCommandHistoryEntriesCompanion
    extends UpdateCompanion<ProjectCommandHistoryRow> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> command;
  final Value<int> createdAtEpochMs;
  final Value<int> rowid;
  const ProjectCommandHistoryEntriesCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.command = const Value.absent(),
    this.createdAtEpochMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectCommandHistoryEntriesCompanion.insert({
    required String id,
    required String projectId,
    required String command,
    required int createdAtEpochMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       command = Value(command),
       createdAtEpochMs = Value(createdAtEpochMs);
  static Insertable<ProjectCommandHistoryRow> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? command,
    Expression<int>? createdAtEpochMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (command != null) 'command': command,
      if (createdAtEpochMs != null) 'created_at_epoch_ms': createdAtEpochMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectCommandHistoryEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? command,
    Value<int>? createdAtEpochMs,
    Value<int>? rowid,
  }) {
    return ProjectCommandHistoryEntriesCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      command: command ?? this.command,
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
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (command.present) {
      map['command'] = Variable<String>(command.value);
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
    return (StringBuffer('ProjectCommandHistoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('command: $command, ')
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
  late final $ServerGroupsTable serverGroups = $ServerGroupsTable(this);
  late final $ServersTable servers = $ServersTable(this);
  late final $ServerTagsTable serverTags = $ServerTagsTable(this);
  late final $ServerTagLinksTable serverTagLinks = $ServerTagLinksTable(this);
  late final $TrustedHostFingerprintsTable trustedHostFingerprints =
      $TrustedHostFingerprintsTable(this);
  late final $ProjectsTable projects = $ProjectsTable(this);
  late final $ProjectNotesTable projectNotes = $ProjectNotesTable(this);
  late final $ProjectShortcutGroupsTable projectShortcutGroups =
      $ProjectShortcutGroupsTable(this);
  late final $ProjectShortcutsTable projectShortcuts = $ProjectShortcutsTable(
    this,
  );
  late final $ProjectTemplatesTable projectTemplates = $ProjectTemplatesTable(
    this,
  );
  late final $TemplateShortcutGroupsTable templateShortcutGroups =
      $TemplateShortcutGroupsTable(this);
  late final $TemplateShortcutsTable templateShortcuts =
      $TemplateShortcutsTable(this);
  late final $TerminalTabsTable terminalTabs = $TerminalTabsTable(this);
  late final $GlobalShortcutGroupsTable globalShortcutGroups =
      $GlobalShortcutGroupsTable(this);
  late final $GlobalShortcutsTable globalShortcuts = $GlobalShortcutsTable(
    this,
  );
  late final $ProjectCommandHistoryEntriesTable projectCommandHistoryEntries =
      $ProjectCommandHistoryEntriesTable(this);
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
    projects,
    projectNotes,
    projectShortcutGroups,
    projectShortcuts,
    projectTemplates,
    templateShortcutGroups,
    templateShortcuts,
    terminalTabs,
    globalShortcutGroups,
    globalShortcuts,
    projectCommandHistoryEntries,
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
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'servers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('projects', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ssh_key_metadata_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('projects', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_shortcut_groups', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_shortcuts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'project_shortcut_groups',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_shortcuts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'project_templates',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('template_shortcut_groups', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'project_templates',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('template_shortcuts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'template_shortcut_groups',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('template_shortcuts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('terminal_tabs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'global_shortcut_groups',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('global_shortcuts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('project_command_history_entries', kind: UpdateKind.delete),
      ],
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

  static MultiTypedResultKey<$ProjectsTable, List<ProjectRow>>
  _projectsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projects,
    aliasName: 'ssh_key_metadata_entries__id__projects__ssh_key_id',
  );

  $$ProjectsTableProcessedTableManager get projectsRefs {
    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.sshKeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectsRefsTable($_db));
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

  Expression<bool> projectsRefs(
    Expression<bool> Function($$ProjectsTableFilterComposer f) f,
  ) {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.sshKeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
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

  Expression<T> projectsRefs<T extends Object>(
    Expression<T> Function($$ProjectsTableAnnotationComposer a) f,
  ) {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.sshKeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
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
          PrefetchHooks Function({bool serversRefs, bool projectsRefs})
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
          prefetchHooksCallback: ({serversRefs = false, projectsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (serversRefs) db.servers,
                if (projectsRefs) db.projects,
              ],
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
                  if (projectsRefs)
                    await $_getPrefetchedDataByColumns<
                      SshKeyMetadataEntry,
                      $SshKeyMetadataEntriesTable,
                      ProjectRow,
                      $ProjectsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SshKeyMetadataEntriesTableReferences
                          ._projectsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SshKeyMetadataEntriesTableReferences(
                            db,
                            table,
                            p0,
                          ).projectsRefs,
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
      PrefetchHooks Function({bool serversRefs, bool projectsRefs})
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

  static MultiTypedResultKey<$ProjectsTable, List<ProjectRow>>
  _projectsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projects,
    aliasName: 'servers__id__projects__server_id',
  );

  $$ProjectsTableProcessedTableManager get projectsRefs {
    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.serverId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectsRefsTable($_db));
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

  Expression<bool> projectsRefs(
    Expression<bool> Function($$ProjectsTableFilterComposer f) f,
  ) {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.serverId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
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

  Expression<T> projectsRefs<T extends Object>(
    Expression<T> Function($$ProjectsTableAnnotationComposer a) f,
  ) {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.serverId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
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
            bool projectsRefs,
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
                projectsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (serverTagLinksRefs) db.serverTagLinks,
                    if (projectsRefs) db.projects,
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
                      if (projectsRefs)
                        await $_getPrefetchedDataByColumns<
                          ServerRow,
                          $ServersTable,
                          ProjectRow,
                          $ProjectsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ServersTableReferences
                              ._projectsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServersTableReferences(
                                db,
                                table,
                                p0,
                              ).projectsRefs,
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
        bool projectsRefs,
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
typedef $$ProjectsTableCreateCompanionBuilder = ProjectsCompanion Function({
  required String id,
  required String serverId,
  required String name,
  required String remotePath,
  required String projectTypeValue,
  Value<String?> sshKeyId,
  required String connectionBehaviorValue,
  Value<bool> notifyOnCommandComplete,
  required int createdAtEpochMs,
  required int updatedAtEpochMs,
  Value<int> rowid,
});
typedef $$ProjectsTableUpdateCompanionBuilder = ProjectsCompanion Function({
  Value<String> id,
  Value<String> serverId,
  Value<String> name,
  Value<String> remotePath,
  Value<String> projectTypeValue,
  Value<String?> sshKeyId,
  Value<String> connectionBehaviorValue,
  Value<bool> notifyOnCommandComplete,
  Value<int> createdAtEpochMs,
  Value<int> updatedAtEpochMs,
  Value<int> rowid,
});

final class $$ProjectsTableReferences
    extends BaseReferences<_$AppDatabase, $ProjectsTable, ProjectRow> {
  $$ProjectsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ServersTable _serverIdTable(_$AppDatabase db) =>
      db.servers.createAlias('projects__server_id__servers__id');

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

  static $SshKeyMetadataEntriesTable _sshKeyIdTable(_$AppDatabase db) => db
      .sshKeyMetadataEntries
      .createAlias('projects__ssh_key_id__ssh_key_metadata_entries__id');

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

  static MultiTypedResultKey<$ProjectNotesTable, List<ProjectNoteRow>>
  _projectNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectNotes,
    aliasName: 'projects__id__project_notes__project_id',
  );

  $$ProjectNotesTableProcessedTableManager get projectNotesRefs {
    final manager = $$ProjectNotesTableTableManager(
      $_db,
      $_db.projectNotes,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ProjectShortcutGroupsTable,
    List<ProjectShortcutGroupRow>
  >
  _projectShortcutGroupsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectShortcutGroups,
        aliasName: 'projects__id__project_shortcut_groups__project_id',
      );

  $$ProjectShortcutGroupsTableProcessedTableManager
  get projectShortcutGroupsRefs {
    final manager = $$ProjectShortcutGroupsTableTableManager(
      $_db,
      $_db.projectShortcutGroups,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectShortcutGroupsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectShortcutsTable, List<ProjectShortcutRow>>
  _projectShortcutsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectShortcuts,
    aliasName: 'projects__id__project_shortcuts__project_id',
  );

  $$ProjectShortcutsTableProcessedTableManager get projectShortcutsRefs {
    final manager = $$ProjectShortcutsTableTableManager(
      $_db,
      $_db.projectShortcuts,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectShortcutsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TerminalTabsTable, List<TerminalTabRow>>
  _terminalTabsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.terminalTabs,
    aliasName: 'projects__id__terminal_tabs__project_id',
  );

  $$TerminalTabsTableProcessedTableManager get terminalTabsRefs {
    final manager = $$TerminalTabsTableTableManager(
      $_db,
      $_db.terminalTabs,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_terminalTabsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ProjectCommandHistoryEntriesTable,
    List<ProjectCommandHistoryRow>
  >
  _projectCommandHistoryEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectCommandHistoryEntries,
        aliasName: 'projects__id__project_command_history_entries__project_id',
      );

  $$ProjectCommandHistoryEntriesTableProcessedTableManager
  get projectCommandHistoryEntriesRefs {
    final manager = $$ProjectCommandHistoryEntriesTableTableManager(
      $_db,
      $_db.projectCommandHistoryEntries,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectCommandHistoryEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProjectsTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectsTable> {
  $$ProjectsTableFilterComposer({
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

  ColumnFilters<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectTypeValue => $composableBuilder(
    column: $table.projectTypeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get connectionBehaviorValue => $composableBuilder(
    column: $table.connectionBehaviorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnCommandComplete => $composableBuilder(
    column: $table.notifyOnCommandComplete,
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

  Expression<bool> projectNotesRefs(
    Expression<bool> Function($$ProjectNotesTableFilterComposer f) f,
  ) {
    final $$ProjectNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectNotes,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectNotesTableFilterComposer(
            $db: $db,
            $table: $db.projectNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectShortcutGroupsRefs(
    Expression<bool> Function($$ProjectShortcutGroupsTableFilterComposer f) f,
  ) {
    final $$ProjectShortcutGroupsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectShortcutGroups,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectShortcutGroupsTableFilterComposer(
                $db: $db,
                $table: $db.projectShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> projectShortcutsRefs(
    Expression<bool> Function($$ProjectShortcutsTableFilterComposer f) f,
  ) {
    final $$ProjectShortcutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectShortcuts,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectShortcutsTableFilterComposer(
            $db: $db,
            $table: $db.projectShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> terminalTabsRefs(
    Expression<bool> Function($$TerminalTabsTableFilterComposer f) f,
  ) {
    final $$TerminalTabsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.terminalTabs,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TerminalTabsTableFilterComposer(
            $db: $db,
            $table: $db.terminalTabs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectCommandHistoryEntriesRefs(
    Expression<bool> Function(
      $$ProjectCommandHistoryEntriesTableFilterComposer f,
    )
    f,
  ) {
    final $$ProjectCommandHistoryEntriesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectCommandHistoryEntries,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectCommandHistoryEntriesTableFilterComposer(
                $db: $db,
                $table: $db.projectCommandHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectsTable> {
  $$ProjectsTableOrderingComposer({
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

  ColumnOrderings<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectTypeValue => $composableBuilder(
    column: $table.projectTypeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get connectionBehaviorValue => $composableBuilder(
    column: $table.connectionBehaviorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnCommandComplete => $composableBuilder(
    column: $table.notifyOnCommandComplete,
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
}

class $$ProjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectsTable> {
  $$ProjectsTableAnnotationComposer({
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

  GeneratedColumn<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectTypeValue => $composableBuilder(
    column: $table.projectTypeValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get connectionBehaviorValue => $composableBuilder(
    column: $table.connectionBehaviorValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnCommandComplete => $composableBuilder(
    column: $table.notifyOnCommandComplete,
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

  Expression<T> projectNotesRefs<T extends Object>(
    Expression<T> Function($$ProjectNotesTableAnnotationComposer a) f,
  ) {
    final $$ProjectNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectNotes,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectShortcutGroupsRefs<T extends Object>(
    Expression<T> Function($$ProjectShortcutGroupsTableAnnotationComposer a) f,
  ) {
    final $$ProjectShortcutGroupsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectShortcutGroups,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectShortcutGroupsTableAnnotationComposer(
                $db: $db,
                $table: $db.projectShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> projectShortcutsRefs<T extends Object>(
    Expression<T> Function($$ProjectShortcutsTableAnnotationComposer a) f,
  ) {
    final $$ProjectShortcutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectShortcuts,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectShortcutsTableAnnotationComposer(
            $db: $db,
            $table: $db.projectShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> terminalTabsRefs<T extends Object>(
    Expression<T> Function($$TerminalTabsTableAnnotationComposer a) f,
  ) {
    final $$TerminalTabsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.terminalTabs,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TerminalTabsTableAnnotationComposer(
            $db: $db,
            $table: $db.terminalTabs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectCommandHistoryEntriesRefs<T extends Object>(
    Expression<T> Function(
      $$ProjectCommandHistoryEntriesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ProjectCommandHistoryEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectCommandHistoryEntries,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectCommandHistoryEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.projectCommandHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectsTable,
          ProjectRow,
          $$ProjectsTableFilterComposer,
          $$ProjectsTableOrderingComposer,
          $$ProjectsTableAnnotationComposer,
          $$ProjectsTableCreateCompanionBuilder,
          $$ProjectsTableUpdateCompanionBuilder,
          (ProjectRow, $$ProjectsTableReferences),
          ProjectRow,
          PrefetchHooks Function({
            bool serverId,
            bool sshKeyId,
            bool projectNotesRefs,
            bool projectShortcutGroupsRefs,
            bool projectShortcutsRefs,
            bool terminalTabsRefs,
            bool projectCommandHistoryEntriesRefs,
          })
        > {
  $$ProjectsTableTableManager(_$AppDatabase db, $ProjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> serverId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> remotePath = const Value.absent(),
                Value<String> projectTypeValue = const Value.absent(),
                Value<String?> sshKeyId = const Value.absent(),
                Value<String> connectionBehaviorValue = const Value.absent(),
                Value<bool> notifyOnCommandComplete = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion(
                id: id,
                serverId: serverId,
                name: name,
                remotePath: remotePath,
                projectTypeValue: projectTypeValue,
                sshKeyId: sshKeyId,
                connectionBehaviorValue: connectionBehaviorValue,
                notifyOnCommandComplete: notifyOnCommandComplete,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String serverId,
                required String name,
                required String remotePath,
                required String projectTypeValue,
                Value<String?> sshKeyId = const Value.absent(),
                required String connectionBehaviorValue,
                Value<bool> notifyOnCommandComplete = const Value.absent(),
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion.insert(
                id: id,
                serverId: serverId,
                name: name,
                remotePath: remotePath,
                projectTypeValue: projectTypeValue,
                sshKeyId: sshKeyId,
                connectionBehaviorValue: connectionBehaviorValue,
                notifyOnCommandComplete: notifyOnCommandComplete,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectsTable, ProjectRow>(table),
                  $$ProjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                serverId = false,
                sshKeyId = false,
                projectNotesRefs = false,
                projectShortcutGroupsRefs = false,
                projectShortcutsRefs = false,
                terminalTabsRefs = false,
                projectCommandHistoryEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (projectNotesRefs) db.projectNotes,
                    if (projectShortcutGroupsRefs) db.projectShortcutGroups,
                    if (projectShortcutsRefs) db.projectShortcuts,
                    if (terminalTabsRefs) db.terminalTabs,
                    if (projectCommandHistoryEntriesRefs)
                      db.projectCommandHistoryEntries,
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
                        if (serverId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.serverId,
                            referencedTable: $$ProjectsTableReferences
                                ._serverIdTable(db),
                            referencedColumn: $$ProjectsTableReferences
                                ._serverIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (sshKeyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sshKeyId,
                            referencedTable: $$ProjectsTableReferences
                                ._sshKeyIdTable(db),
                            referencedColumn: $$ProjectsTableReferences
                                ._sshKeyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (projectNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectRow,
                          $ProjectsTable,
                          ProjectNoteRow,
                          $ProjectNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectShortcutGroupsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectRow,
                          $ProjectsTable,
                          ProjectShortcutGroupRow,
                          $ProjectShortcutGroupsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectShortcutGroupsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectShortcutGroupsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectShortcutsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectRow,
                          $ProjectsTable,
                          ProjectShortcutRow,
                          $ProjectShortcutsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectShortcutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectShortcutsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (terminalTabsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectRow,
                          $ProjectsTable,
                          TerminalTabRow,
                          $TerminalTabsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._terminalTabsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).terminalTabsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectCommandHistoryEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectRow,
                          $ProjectsTable,
                          ProjectCommandHistoryRow,
                          $ProjectCommandHistoryEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectCommandHistoryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectCommandHistoryEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectsTable,
      ProjectRow,
      $$ProjectsTableFilterComposer,
      $$ProjectsTableOrderingComposer,
      $$ProjectsTableAnnotationComposer,
      $$ProjectsTableCreateCompanionBuilder,
      $$ProjectsTableUpdateCompanionBuilder,
      (ProjectRow, $$ProjectsTableReferences),
      ProjectRow,
      PrefetchHooks Function({
        bool serverId,
        bool sshKeyId,
        bool projectNotesRefs,
        bool projectShortcutGroupsRefs,
        bool projectShortcutsRefs,
        bool terminalTabsRefs,
        bool projectCommandHistoryEntriesRefs,
      })
    >;
typedef $$ProjectNotesTableCreateCompanionBuilder =
    ProjectNotesCompanion Function({
      required String projectId,
      Value<String> content,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$ProjectNotesTableUpdateCompanionBuilder =
    ProjectNotesCompanion Function({
      Value<String> projectId,
      Value<String> content,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$ProjectNotesTableReferences
    extends BaseReferences<_$AppDatabase, $ProjectNotesTable, ProjectNoteRow> {
  $$ProjectNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.projects.createAlias('project_notes__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectNotesTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectNotesTable> {
  $$ProjectNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectNotesTable> {
  $$ProjectNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectNotesTable> {
  $$ProjectNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectNotesTable,
          ProjectNoteRow,
          $$ProjectNotesTableFilterComposer,
          $$ProjectNotesTableOrderingComposer,
          $$ProjectNotesTableAnnotationComposer,
          $$ProjectNotesTableCreateCompanionBuilder,
          $$ProjectNotesTableUpdateCompanionBuilder,
          (ProjectNoteRow, $$ProjectNotesTableReferences),
          ProjectNoteRow,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectNotesTableTableManager(_$AppDatabase db, $ProjectNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> projectId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectNotesCompanion(
                projectId: projectId,
                content: content,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String projectId,
                Value<String> content = const Value.absent(),
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ProjectNotesCompanion.insert(
                projectId: projectId,
                content: content,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectNotesTable, ProjectNoteRow>(table),
                  $$ProjectNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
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
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectNotesTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectNotesTableReferences
                            ._projectIdTable(db)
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

typedef $$ProjectNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectNotesTable,
      ProjectNoteRow,
      $$ProjectNotesTableFilterComposer,
      $$ProjectNotesTableOrderingComposer,
      $$ProjectNotesTableAnnotationComposer,
      $$ProjectNotesTableCreateCompanionBuilder,
      $$ProjectNotesTableUpdateCompanionBuilder,
      (ProjectNoteRow, $$ProjectNotesTableReferences),
      ProjectNoteRow,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$ProjectShortcutGroupsTableCreateCompanionBuilder =
    ProjectShortcutGroupsCompanion Function({
      required String id,
      required String projectId,
      required String name,
      required int sortOrder,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$ProjectShortcutGroupsTableUpdateCompanionBuilder =
    ProjectShortcutGroupsCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> name,
      Value<int> sortOrder,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$ProjectShortcutGroupsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProjectShortcutGroupsTable,
          ProjectShortcutGroupRow
        > {
  $$ProjectShortcutGroupsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$AppDatabase db) => db.projects
      .createAlias('project_shortcut_groups__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ProjectShortcutsTable, List<ProjectShortcutRow>>
  _projectShortcutsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectShortcuts,
    aliasName: 'project_shortcut_groups__id__project_shortcuts__group_id',
  );

  $$ProjectShortcutsTableProcessedTableManager get projectShortcutsRefs {
    final manager = $$ProjectShortcutsTableTableManager(
      $_db,
      $_db.projectShortcuts,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectShortcutsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProjectShortcutGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectShortcutGroupsTable> {
  $$ProjectShortcutGroupsTableFilterComposer({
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

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> projectShortcutsRefs(
    Expression<bool> Function($$ProjectShortcutsTableFilterComposer f) f,
  ) {
    final $$ProjectShortcutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectShortcuts,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectShortcutsTableFilterComposer(
            $db: $db,
            $table: $db.projectShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectShortcutGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectShortcutGroupsTable> {
  $$ProjectShortcutGroupsTableOrderingComposer({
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

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectShortcutGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectShortcutGroupsTable> {
  $$ProjectShortcutGroupsTableAnnotationComposer({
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

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> projectShortcutsRefs<T extends Object>(
    Expression<T> Function($$ProjectShortcutsTableAnnotationComposer a) f,
  ) {
    final $$ProjectShortcutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectShortcuts,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectShortcutsTableAnnotationComposer(
            $db: $db,
            $table: $db.projectShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectShortcutGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectShortcutGroupsTable,
          ProjectShortcutGroupRow,
          $$ProjectShortcutGroupsTableFilterComposer,
          $$ProjectShortcutGroupsTableOrderingComposer,
          $$ProjectShortcutGroupsTableAnnotationComposer,
          $$ProjectShortcutGroupsTableCreateCompanionBuilder,
          $$ProjectShortcutGroupsTableUpdateCompanionBuilder,
          (ProjectShortcutGroupRow, $$ProjectShortcutGroupsTableReferences),
          ProjectShortcutGroupRow,
          PrefetchHooks Function({bool projectId, bool projectShortcutsRefs})
        > {
  $$ProjectShortcutGroupsTableTableManager(
    _$AppDatabase db,
    $ProjectShortcutGroupsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectShortcutGroupsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ProjectShortcutGroupsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProjectShortcutGroupsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectShortcutGroupsCompanion(
                id: id,
                projectId: projectId,
                name: name,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String name,
                required int sortOrder,
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ProjectShortcutGroupsCompanion.insert(
                id: id,
                projectId: projectId,
                name: name,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ProjectShortcutGroupsTable,
                    ProjectShortcutGroupRow
                  >(table),
                  $$ProjectShortcutGroupsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({projectId = false, projectShortcutsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (projectShortcutsRefs) db.projectShortcuts,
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
                        if (projectId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.projectId,
                            referencedTable:
                                $$ProjectShortcutGroupsTableReferences
                                    ._projectIdTable(db),
                            referencedColumn:
                                $$ProjectShortcutGroupsTableReferences
                                    ._projectIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (projectShortcutsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectShortcutGroupRow,
                          $ProjectShortcutGroupsTable,
                          ProjectShortcutRow,
                          $ProjectShortcutsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$ProjectShortcutGroupsTableReferences
                                  ._projectShortcutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectShortcutGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectShortcutsRefs,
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

typedef $$ProjectShortcutGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectShortcutGroupsTable,
      ProjectShortcutGroupRow,
      $$ProjectShortcutGroupsTableFilterComposer,
      $$ProjectShortcutGroupsTableOrderingComposer,
      $$ProjectShortcutGroupsTableAnnotationComposer,
      $$ProjectShortcutGroupsTableCreateCompanionBuilder,
      $$ProjectShortcutGroupsTableUpdateCompanionBuilder,
      (ProjectShortcutGroupRow, $$ProjectShortcutGroupsTableReferences),
      ProjectShortcutGroupRow,
      PrefetchHooks Function({bool projectId, bool projectShortcutsRefs})
    >;
typedef $$ProjectShortcutsTableCreateCompanionBuilder =
    ProjectShortcutsCompanion Function({
      required String id,
      required String projectId,
      required String groupId,
      required String name,
      required String command,
      Value<bool> isFavorite,
      required int sortOrder,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$ProjectShortcutsTableUpdateCompanionBuilder =
    ProjectShortcutsCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> groupId,
      Value<String> name,
      Value<String> command,
      Value<bool> isFavorite,
      Value<int> sortOrder,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$ProjectShortcutsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProjectShortcutsTable,
          ProjectShortcutRow
        > {
  $$ProjectShortcutsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.projects.createAlias('project_shortcuts__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProjectShortcutGroupsTable _groupIdTable(_$AppDatabase db) => db
      .projectShortcutGroups
      .createAlias('project_shortcuts__group_id__project_shortcut_groups__id');

  $$ProjectShortcutGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$ProjectShortcutGroupsTableTableManager(
      $_db,
      $_db.projectShortcutGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectShortcutsTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectShortcutsTable> {
  $$ProjectShortcutsTableFilterComposer({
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

  ColumnFilters<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProjectShortcutGroupsTableFilterComposer get groupId {
    final $$ProjectShortcutGroupsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.projectShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectShortcutGroupsTableFilterComposer(
                $db: $db,
                $table: $db.projectShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProjectShortcutsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectShortcutsTable> {
  $$ProjectShortcutsTableOrderingComposer({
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

  ColumnOrderings<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProjectShortcutGroupsTableOrderingComposer get groupId {
    final $$ProjectShortcutGroupsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.projectShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectShortcutGroupsTableOrderingComposer(
                $db: $db,
                $table: $db.projectShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProjectShortcutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectShortcutsTable> {
  $$ProjectShortcutsTableAnnotationComposer({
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

  GeneratedColumn<String> get command =>
      $composableBuilder(column: $table.command, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProjectShortcutGroupsTableAnnotationComposer get groupId {
    final $$ProjectShortcutGroupsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.projectShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectShortcutGroupsTableAnnotationComposer(
                $db: $db,
                $table: $db.projectShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProjectShortcutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectShortcutsTable,
          ProjectShortcutRow,
          $$ProjectShortcutsTableFilterComposer,
          $$ProjectShortcutsTableOrderingComposer,
          $$ProjectShortcutsTableAnnotationComposer,
          $$ProjectShortcutsTableCreateCompanionBuilder,
          $$ProjectShortcutsTableUpdateCompanionBuilder,
          (ProjectShortcutRow, $$ProjectShortcutsTableReferences),
          ProjectShortcutRow,
          PrefetchHooks Function({bool projectId, bool groupId})
        > {
  $$ProjectShortcutsTableTableManager(
    _$AppDatabase db,
    $ProjectShortcutsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectShortcutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectShortcutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectShortcutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> command = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectShortcutsCompanion(
                id: id,
                projectId: projectId,
                groupId: groupId,
                name: name,
                command: command,
                isFavorite: isFavorite,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String groupId,
                required String name,
                required String command,
                Value<bool> isFavorite = const Value.absent(),
                required int sortOrder,
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ProjectShortcutsCompanion.insert(
                id: id,
                projectId: projectId,
                groupId: groupId,
                name: name,
                command: command,
                isFavorite: isFavorite,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectShortcutsTable, ProjectShortcutRow>(
                    table,
                  ),
                  $$ProjectShortcutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false, groupId = false}) {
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
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectShortcutsTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectShortcutsTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (groupId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.groupId,
                        referencedTable: $$ProjectShortcutsTableReferences
                            ._groupIdTable(db),
                        referencedColumn: $$ProjectShortcutsTableReferences
                            ._groupIdTable(db)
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

typedef $$ProjectShortcutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectShortcutsTable,
      ProjectShortcutRow,
      $$ProjectShortcutsTableFilterComposer,
      $$ProjectShortcutsTableOrderingComposer,
      $$ProjectShortcutsTableAnnotationComposer,
      $$ProjectShortcutsTableCreateCompanionBuilder,
      $$ProjectShortcutsTableUpdateCompanionBuilder,
      (ProjectShortcutRow, $$ProjectShortcutsTableReferences),
      ProjectShortcutRow,
      PrefetchHooks Function({bool projectId, bool groupId})
    >;
typedef $$ProjectTemplatesTableCreateCompanionBuilder =
    ProjectTemplatesCompanion Function({
      required String id,
      required String name,
      required String projectTypeValue,
      Value<String> description,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$ProjectTemplatesTableUpdateCompanionBuilder =
    ProjectTemplatesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> projectTypeValue,
      Value<String> description,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$ProjectTemplatesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProjectTemplatesTable,
          ProjectTemplateRow
        > {
  $$ProjectTemplatesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $TemplateShortcutGroupsTable,
    List<TemplateShortcutGroupRow>
  >
  _templateShortcutGroupsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.templateShortcutGroups,
        aliasName:
            'project_templates__id__template_shortcut_groups__template_id',
      );

  $$TemplateShortcutGroupsTableProcessedTableManager
  get templateShortcutGroupsRefs {
    final manager = $$TemplateShortcutGroupsTableTableManager(
      $_db,
      $_db.templateShortcutGroups,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _templateShortcutGroupsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TemplateShortcutsTable, List<TemplateShortcutRow>>
  _templateShortcutsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.templateShortcuts,
        aliasName: 'project_templates__id__template_shortcuts__template_id',
      );

  $$TemplateShortcutsTableProcessedTableManager get templateShortcutsRefs {
    final manager = $$TemplateShortcutsTableTableManager(
      $_db,
      $_db.templateShortcuts,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _templateShortcutsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProjectTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectTemplatesTable> {
  $$ProjectTemplatesTableFilterComposer({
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

  ColumnFilters<String> get projectTypeValue => $composableBuilder(
    column: $table.projectTypeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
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

  Expression<bool> templateShortcutGroupsRefs(
    Expression<bool> Function($$TemplateShortcutGroupsTableFilterComposer f) f,
  ) {
    final $$TemplateShortcutGroupsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.templateShortcutGroups,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateShortcutGroupsTableFilterComposer(
                $db: $db,
                $table: $db.templateShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> templateShortcutsRefs(
    Expression<bool> Function($$TemplateShortcutsTableFilterComposer f) f,
  ) {
    final $$TemplateShortcutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templateShortcuts,
      getReferencedColumn: (t) => t.templateId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateShortcutsTableFilterComposer(
            $db: $db,
            $table: $db.templateShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectTemplatesTable> {
  $$ProjectTemplatesTableOrderingComposer({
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

  ColumnOrderings<String> get projectTypeValue => $composableBuilder(
    column: $table.projectTypeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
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

class $$ProjectTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectTemplatesTable> {
  $$ProjectTemplatesTableAnnotationComposer({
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

  GeneratedColumn<String> get projectTypeValue => $composableBuilder(
    column: $table.projectTypeValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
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

  Expression<T> templateShortcutGroupsRefs<T extends Object>(
    Expression<T> Function($$TemplateShortcutGroupsTableAnnotationComposer a) f,
  ) {
    final $$TemplateShortcutGroupsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.templateShortcutGroups,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateShortcutGroupsTableAnnotationComposer(
                $db: $db,
                $table: $db.templateShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> templateShortcutsRefs<T extends Object>(
    Expression<T> Function($$TemplateShortcutsTableAnnotationComposer a) f,
  ) {
    final $$TemplateShortcutsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.templateShortcuts,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateShortcutsTableAnnotationComposer(
                $db: $db,
                $table: $db.templateShortcuts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProjectTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectTemplatesTable,
          ProjectTemplateRow,
          $$ProjectTemplatesTableFilterComposer,
          $$ProjectTemplatesTableOrderingComposer,
          $$ProjectTemplatesTableAnnotationComposer,
          $$ProjectTemplatesTableCreateCompanionBuilder,
          $$ProjectTemplatesTableUpdateCompanionBuilder,
          (ProjectTemplateRow, $$ProjectTemplatesTableReferences),
          ProjectTemplateRow,
          PrefetchHooks Function({
            bool templateShortcutGroupsRefs,
            bool templateShortcutsRefs,
          })
        > {
  $$ProjectTemplatesTableTableManager(
    _$AppDatabase db,
    $ProjectTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> projectTypeValue = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectTemplatesCompanion(
                id: id,
                name: name,
                projectTypeValue: projectTypeValue,
                description: description,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String projectTypeValue,
                Value<String> description = const Value.absent(),
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ProjectTemplatesCompanion.insert(
                id: id,
                name: name,
                projectTypeValue: projectTypeValue,
                description: description,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectTemplatesTable, ProjectTemplateRow>(
                    table,
                  ),
                  $$ProjectTemplatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                templateShortcutGroupsRefs = false,
                templateShortcutsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (templateShortcutGroupsRefs) db.templateShortcutGroups,
                    if (templateShortcutsRefs) db.templateShortcuts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (templateShortcutGroupsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectTemplateRow,
                          $ProjectTemplatesTable,
                          TemplateShortcutGroupRow,
                          $TemplateShortcutGroupsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectTemplatesTableReferences
                              ._templateShortcutGroupsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectTemplatesTableReferences(
                                db,
                                table,
                                p0,
                              ).templateShortcutGroupsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'template_id',
                          typedResults: items,
                        ),
                      if (templateShortcutsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProjectTemplateRow,
                          $ProjectTemplatesTable,
                          TemplateShortcutRow,
                          $TemplateShortcutsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectTemplatesTableReferences
                              ._templateShortcutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectTemplatesTableReferences(
                                db,
                                table,
                                p0,
                              ).templateShortcutsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'template_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProjectTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectTemplatesTable,
      ProjectTemplateRow,
      $$ProjectTemplatesTableFilterComposer,
      $$ProjectTemplatesTableOrderingComposer,
      $$ProjectTemplatesTableAnnotationComposer,
      $$ProjectTemplatesTableCreateCompanionBuilder,
      $$ProjectTemplatesTableUpdateCompanionBuilder,
      (ProjectTemplateRow, $$ProjectTemplatesTableReferences),
      ProjectTemplateRow,
      PrefetchHooks Function({
        bool templateShortcutGroupsRefs,
        bool templateShortcutsRefs,
      })
    >;
typedef $$TemplateShortcutGroupsTableCreateCompanionBuilder =
    TemplateShortcutGroupsCompanion Function({
      required String id,
      required String templateId,
      required String name,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$TemplateShortcutGroupsTableUpdateCompanionBuilder =
    TemplateShortcutGroupsCompanion Function({
      Value<String> id,
      Value<String> templateId,
      Value<String> name,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$TemplateShortcutGroupsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TemplateShortcutGroupsTable,
          TemplateShortcutGroupRow
        > {
  $$TemplateShortcutGroupsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectTemplatesTable _templateIdTable(_$AppDatabase db) =>
      db.projectTemplates.createAlias(
        'template_shortcut_groups__template_id__project_templates__id',
      );

  $$ProjectTemplatesTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<String>('template_id')!;

    final manager = $$ProjectTemplatesTableTableManager(
      $_db,
      $_db.projectTemplates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TemplateShortcutsTable, List<TemplateShortcutRow>>
  _templateShortcutsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.templateShortcuts,
        aliasName: 'template_shortcut_groups__id__template_shortcuts__group_id',
      );

  $$TemplateShortcutsTableProcessedTableManager get templateShortcutsRefs {
    final manager = $$TemplateShortcutsTableTableManager(
      $_db,
      $_db.templateShortcuts,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _templateShortcutsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TemplateShortcutGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $TemplateShortcutGroupsTable> {
  $$TemplateShortcutGroupsTableFilterComposer({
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

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectTemplatesTableFilterComposer get templateId {
    final $$ProjectTemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.projectTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTemplatesTableFilterComposer(
            $db: $db,
            $table: $db.projectTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> templateShortcutsRefs(
    Expression<bool> Function($$TemplateShortcutsTableFilterComposer f) f,
  ) {
    final $$TemplateShortcutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templateShortcuts,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateShortcutsTableFilterComposer(
            $db: $db,
            $table: $db.templateShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplateShortcutGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplateShortcutGroupsTable> {
  $$TemplateShortcutGroupsTableOrderingComposer({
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

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectTemplatesTableOrderingComposer get templateId {
    final $$ProjectTemplatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.projectTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTemplatesTableOrderingComposer(
            $db: $db,
            $table: $db.projectTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TemplateShortcutGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplateShortcutGroupsTable> {
  $$TemplateShortcutGroupsTableAnnotationComposer({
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

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ProjectTemplatesTableAnnotationComposer get templateId {
    final $$ProjectTemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.projectTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> templateShortcutsRefs<T extends Object>(
    Expression<T> Function($$TemplateShortcutsTableAnnotationComposer a) f,
  ) {
    final $$TemplateShortcutsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.templateShortcuts,
          getReferencedColumn: (t) => t.groupId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateShortcutsTableAnnotationComposer(
                $db: $db,
                $table: $db.templateShortcuts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TemplateShortcutGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplateShortcutGroupsTable,
          TemplateShortcutGroupRow,
          $$TemplateShortcutGroupsTableFilterComposer,
          $$TemplateShortcutGroupsTableOrderingComposer,
          $$TemplateShortcutGroupsTableAnnotationComposer,
          $$TemplateShortcutGroupsTableCreateCompanionBuilder,
          $$TemplateShortcutGroupsTableUpdateCompanionBuilder,
          (TemplateShortcutGroupRow, $$TemplateShortcutGroupsTableReferences),
          TemplateShortcutGroupRow,
          PrefetchHooks Function({bool templateId, bool templateShortcutsRefs})
        > {
  $$TemplateShortcutGroupsTableTableManager(
    _$AppDatabase db,
    $TemplateShortcutGroupsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateShortcutGroupsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TemplateShortcutGroupsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TemplateShortcutGroupsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplateShortcutGroupsCompanion(
                id: id,
                templateId: templateId,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateId,
                required String name,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => TemplateShortcutGroupsCompanion.insert(
                id: id,
                templateId: templateId,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TemplateShortcutGroupsTable,
                    TemplateShortcutGroupRow
                  >(table),
                  $$TemplateShortcutGroupsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({templateId = false, templateShortcutsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (templateShortcutsRefs) db.templateShortcuts,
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
                        if (templateId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.templateId,
                            referencedTable:
                                $$TemplateShortcutGroupsTableReferences
                                    ._templateIdTable(db),
                            referencedColumn:
                                $$TemplateShortcutGroupsTableReferences
                                    ._templateIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (templateShortcutsRefs)
                        await $_getPrefetchedDataByColumns<
                          TemplateShortcutGroupRow,
                          $TemplateShortcutGroupsTable,
                          TemplateShortcutRow,
                          $TemplateShortcutsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$TemplateShortcutGroupsTableReferences
                                  ._templateShortcutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TemplateShortcutGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).templateShortcutsRefs,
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

typedef $$TemplateShortcutGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplateShortcutGroupsTable,
      TemplateShortcutGroupRow,
      $$TemplateShortcutGroupsTableFilterComposer,
      $$TemplateShortcutGroupsTableOrderingComposer,
      $$TemplateShortcutGroupsTableAnnotationComposer,
      $$TemplateShortcutGroupsTableCreateCompanionBuilder,
      $$TemplateShortcutGroupsTableUpdateCompanionBuilder,
      (TemplateShortcutGroupRow, $$TemplateShortcutGroupsTableReferences),
      TemplateShortcutGroupRow,
      PrefetchHooks Function({bool templateId, bool templateShortcutsRefs})
    >;
typedef $$TemplateShortcutsTableCreateCompanionBuilder =
    TemplateShortcutsCompanion Function({
      required String id,
      required String templateId,
      required String groupId,
      required String name,
      required String command,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$TemplateShortcutsTableUpdateCompanionBuilder =
    TemplateShortcutsCompanion Function({
      Value<String> id,
      Value<String> templateId,
      Value<String> groupId,
      Value<String> name,
      Value<String> command,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$TemplateShortcutsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TemplateShortcutsTable,
          TemplateShortcutRow
        > {
  $$TemplateShortcutsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectTemplatesTable _templateIdTable(_$AppDatabase db) => db
      .projectTemplates
      .createAlias('template_shortcuts__template_id__project_templates__id');

  $$ProjectTemplatesTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<String>('template_id')!;

    final manager = $$ProjectTemplatesTableTableManager(
      $_db,
      $_db.projectTemplates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TemplateShortcutGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.templateShortcutGroups.createAlias(
        'template_shortcuts__group_id__template_shortcut_groups__id',
      );

  $$TemplateShortcutGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$TemplateShortcutGroupsTableTableManager(
      $_db,
      $_db.templateShortcutGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TemplateShortcutsTableFilterComposer
    extends Composer<_$AppDatabase, $TemplateShortcutsTable> {
  $$TemplateShortcutsTableFilterComposer({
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

  ColumnFilters<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectTemplatesTableFilterComposer get templateId {
    final $$ProjectTemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.projectTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTemplatesTableFilterComposer(
            $db: $db,
            $table: $db.projectTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplateShortcutGroupsTableFilterComposer get groupId {
    final $$TemplateShortcutGroupsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.templateShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateShortcutGroupsTableFilterComposer(
                $db: $db,
                $table: $db.templateShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TemplateShortcutsTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplateShortcutsTable> {
  $$TemplateShortcutsTableOrderingComposer({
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

  ColumnOrderings<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectTemplatesTableOrderingComposer get templateId {
    final $$ProjectTemplatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.projectTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTemplatesTableOrderingComposer(
            $db: $db,
            $table: $db.projectTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplateShortcutGroupsTableOrderingComposer get groupId {
    final $$TemplateShortcutGroupsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.templateShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateShortcutGroupsTableOrderingComposer(
                $db: $db,
                $table: $db.templateShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TemplateShortcutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplateShortcutsTable> {
  $$TemplateShortcutsTableAnnotationComposer({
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

  GeneratedColumn<String> get command =>
      $composableBuilder(column: $table.command, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ProjectTemplatesTableAnnotationComposer get templateId {
    final $$ProjectTemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.projectTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplateShortcutGroupsTableAnnotationComposer get groupId {
    final $$TemplateShortcutGroupsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.templateShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateShortcutGroupsTableAnnotationComposer(
                $db: $db,
                $table: $db.templateShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TemplateShortcutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplateShortcutsTable,
          TemplateShortcutRow,
          $$TemplateShortcutsTableFilterComposer,
          $$TemplateShortcutsTableOrderingComposer,
          $$TemplateShortcutsTableAnnotationComposer,
          $$TemplateShortcutsTableCreateCompanionBuilder,
          $$TemplateShortcutsTableUpdateCompanionBuilder,
          (TemplateShortcutRow, $$TemplateShortcutsTableReferences),
          TemplateShortcutRow,
          PrefetchHooks Function({bool templateId, bool groupId})
        > {
  $$TemplateShortcutsTableTableManager(
    _$AppDatabase db,
    $TemplateShortcutsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateShortcutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplateShortcutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplateShortcutsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> command = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplateShortcutsCompanion(
                id: id,
                templateId: templateId,
                groupId: groupId,
                name: name,
                command: command,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateId,
                required String groupId,
                required String name,
                required String command,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => TemplateShortcutsCompanion.insert(
                id: id,
                templateId: templateId,
                groupId: groupId,
                name: name,
                command: command,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TemplateShortcutsTable, TemplateShortcutRow>(
                    table,
                  ),
                  $$TemplateShortcutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateId = false, groupId = false}) {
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
                    if (templateId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.templateId,
                        referencedTable: $$TemplateShortcutsTableReferences
                            ._templateIdTable(db),
                        referencedColumn: $$TemplateShortcutsTableReferences
                            ._templateIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (groupId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.groupId,
                        referencedTable: $$TemplateShortcutsTableReferences
                            ._groupIdTable(db),
                        referencedColumn: $$TemplateShortcutsTableReferences
                            ._groupIdTable(db)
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

typedef $$TemplateShortcutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplateShortcutsTable,
      TemplateShortcutRow,
      $$TemplateShortcutsTableFilterComposer,
      $$TemplateShortcutsTableOrderingComposer,
      $$TemplateShortcutsTableAnnotationComposer,
      $$TemplateShortcutsTableCreateCompanionBuilder,
      $$TemplateShortcutsTableUpdateCompanionBuilder,
      (TemplateShortcutRow, $$TemplateShortcutsTableReferences),
      TemplateShortcutRow,
      PrefetchHooks Function({bool templateId, bool groupId})
    >;
typedef $$TerminalTabsTableCreateCompanionBuilder =
    TerminalTabsCompanion Function({
      required String id,
      required String projectId,
      required String name,
      required int sortOrder,
      required String currentPath,
      Value<double?> fontSize,
      Value<int?> maxScrollbackLines,
      Value<bool> isActive,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$TerminalTabsTableUpdateCompanionBuilder =
    TerminalTabsCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> name,
      Value<int> sortOrder,
      Value<String> currentPath,
      Value<double?> fontSize,
      Value<int?> maxScrollbackLines,
      Value<bool> isActive,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$TerminalTabsTableReferences
    extends BaseReferences<_$AppDatabase, $TerminalTabsTable, TerminalTabRow> {
  $$TerminalTabsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.projects.createAlias('terminal_tabs__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TerminalTabsTableFilterComposer
    extends Composer<_$AppDatabase, $TerminalTabsTable> {
  $$TerminalTabsTableFilterComposer({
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

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentPath => $composableBuilder(
    column: $table.currentPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fontSize => $composableBuilder(
    column: $table.fontSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxScrollbackLines => $composableBuilder(
    column: $table.maxScrollbackLines,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TerminalTabsTableOrderingComposer
    extends Composer<_$AppDatabase, $TerminalTabsTable> {
  $$TerminalTabsTableOrderingComposer({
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

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentPath => $composableBuilder(
    column: $table.currentPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fontSize => $composableBuilder(
    column: $table.fontSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxScrollbackLines => $composableBuilder(
    column: $table.maxScrollbackLines,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TerminalTabsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TerminalTabsTable> {
  $$TerminalTabsTableAnnotationComposer({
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

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get currentPath => $composableBuilder(
    column: $table.currentPath,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fontSize =>
      $composableBuilder(column: $table.fontSize, builder: (column) => column);

  GeneratedColumn<int> get maxScrollbackLines => $composableBuilder(
    column: $table.maxScrollbackLines,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TerminalTabsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TerminalTabsTable,
          TerminalTabRow,
          $$TerminalTabsTableFilterComposer,
          $$TerminalTabsTableOrderingComposer,
          $$TerminalTabsTableAnnotationComposer,
          $$TerminalTabsTableCreateCompanionBuilder,
          $$TerminalTabsTableUpdateCompanionBuilder,
          (TerminalTabRow, $$TerminalTabsTableReferences),
          TerminalTabRow,
          PrefetchHooks Function({bool projectId})
        > {
  $$TerminalTabsTableTableManager(_$AppDatabase db, $TerminalTabsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TerminalTabsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TerminalTabsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TerminalTabsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> currentPath = const Value.absent(),
                Value<double?> fontSize = const Value.absent(),
                Value<int?> maxScrollbackLines = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TerminalTabsCompanion(
                id: id,
                projectId: projectId,
                name: name,
                sortOrder: sortOrder,
                currentPath: currentPath,
                fontSize: fontSize,
                maxScrollbackLines: maxScrollbackLines,
                isActive: isActive,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String name,
                required int sortOrder,
                required String currentPath,
                Value<double?> fontSize = const Value.absent(),
                Value<int?> maxScrollbackLines = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => TerminalTabsCompanion.insert(
                id: id,
                projectId: projectId,
                name: name,
                sortOrder: sortOrder,
                currentPath: currentPath,
                fontSize: fontSize,
                maxScrollbackLines: maxScrollbackLines,
                isActive: isActive,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TerminalTabsTable, TerminalTabRow>(table),
                  $$TerminalTabsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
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
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$TerminalTabsTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$TerminalTabsTableReferences
                            ._projectIdTable(db)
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

typedef $$TerminalTabsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TerminalTabsTable,
      TerminalTabRow,
      $$TerminalTabsTableFilterComposer,
      $$TerminalTabsTableOrderingComposer,
      $$TerminalTabsTableAnnotationComposer,
      $$TerminalTabsTableCreateCompanionBuilder,
      $$TerminalTabsTableUpdateCompanionBuilder,
      (TerminalTabRow, $$TerminalTabsTableReferences),
      TerminalTabRow,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$GlobalShortcutGroupsTableCreateCompanionBuilder =
    GlobalShortcutGroupsCompanion Function({
      required String id,
      required String name,
      required int sortOrder,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$GlobalShortcutGroupsTableUpdateCompanionBuilder =
    GlobalShortcutGroupsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> sortOrder,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$GlobalShortcutGroupsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GlobalShortcutGroupsTable,
          GlobalShortcutGroupRow
        > {
  $$GlobalShortcutGroupsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$GlobalShortcutsTable, List<GlobalShortcutRow>>
  _globalShortcutsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.globalShortcuts,
    aliasName: 'global_shortcut_groups__id__global_shortcuts__group_id',
  );

  $$GlobalShortcutsTableProcessedTableManager get globalShortcutsRefs {
    final manager = $$GlobalShortcutsTableTableManager(
      $_db,
      $_db.globalShortcuts,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _globalShortcutsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GlobalShortcutGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $GlobalShortcutGroupsTable> {
  $$GlobalShortcutGroupsTableFilterComposer({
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

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  Expression<bool> globalShortcutsRefs(
    Expression<bool> Function($$GlobalShortcutsTableFilterComposer f) f,
  ) {
    final $$GlobalShortcutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.globalShortcuts,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlobalShortcutsTableFilterComposer(
            $db: $db,
            $table: $db.globalShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GlobalShortcutGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $GlobalShortcutGroupsTable> {
  $$GlobalShortcutGroupsTableOrderingComposer({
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

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

class $$GlobalShortcutGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GlobalShortcutGroupsTable> {
  $$GlobalShortcutGroupsTableAnnotationComposer({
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

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  Expression<T> globalShortcutsRefs<T extends Object>(
    Expression<T> Function($$GlobalShortcutsTableAnnotationComposer a) f,
  ) {
    final $$GlobalShortcutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.globalShortcuts,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlobalShortcutsTableAnnotationComposer(
            $db: $db,
            $table: $db.globalShortcuts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GlobalShortcutGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GlobalShortcutGroupsTable,
          GlobalShortcutGroupRow,
          $$GlobalShortcutGroupsTableFilterComposer,
          $$GlobalShortcutGroupsTableOrderingComposer,
          $$GlobalShortcutGroupsTableAnnotationComposer,
          $$GlobalShortcutGroupsTableCreateCompanionBuilder,
          $$GlobalShortcutGroupsTableUpdateCompanionBuilder,
          (GlobalShortcutGroupRow, $$GlobalShortcutGroupsTableReferences),
          GlobalShortcutGroupRow,
          PrefetchHooks Function({bool globalShortcutsRefs})
        > {
  $$GlobalShortcutGroupsTableTableManager(
    _$AppDatabase db,
    $GlobalShortcutGroupsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlobalShortcutGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlobalShortcutGroupsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GlobalShortcutGroupsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlobalShortcutGroupsCompanion(
                id: id,
                name: name,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int sortOrder,
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => GlobalShortcutGroupsCompanion.insert(
                id: id,
                name: name,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $GlobalShortcutGroupsTable,
                    GlobalShortcutGroupRow
                  >(table),
                  $$GlobalShortcutGroupsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({globalShortcutsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (globalShortcutsRefs) db.globalShortcuts,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (globalShortcutsRefs)
                    await $_getPrefetchedDataByColumns<
                      GlobalShortcutGroupRow,
                      $GlobalShortcutGroupsTable,
                      GlobalShortcutRow,
                      $GlobalShortcutsTable
                    >(
                      currentTable: table,
                      referencedTable: $$GlobalShortcutGroupsTableReferences
                          ._globalShortcutsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$GlobalShortcutGroupsTableReferences(
                            db,
                            table,
                            p0,
                          ).globalShortcutsRefs,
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

typedef $$GlobalShortcutGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GlobalShortcutGroupsTable,
      GlobalShortcutGroupRow,
      $$GlobalShortcutGroupsTableFilterComposer,
      $$GlobalShortcutGroupsTableOrderingComposer,
      $$GlobalShortcutGroupsTableAnnotationComposer,
      $$GlobalShortcutGroupsTableCreateCompanionBuilder,
      $$GlobalShortcutGroupsTableUpdateCompanionBuilder,
      (GlobalShortcutGroupRow, $$GlobalShortcutGroupsTableReferences),
      GlobalShortcutGroupRow,
      PrefetchHooks Function({bool globalShortcutsRefs})
    >;
typedef $$GlobalShortcutsTableCreateCompanionBuilder =
    GlobalShortcutsCompanion Function({
      required String id,
      required String groupId,
      required String name,
      required String command,
      Value<bool> isFavorite,
      required int sortOrder,
      required int createdAtEpochMs,
      required int updatedAtEpochMs,
      Value<int> rowid,
    });
typedef $$GlobalShortcutsTableUpdateCompanionBuilder =
    GlobalShortcutsCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<String> name,
      Value<String> command,
      Value<bool> isFavorite,
      Value<int> sortOrder,
      Value<int> createdAtEpochMs,
      Value<int> updatedAtEpochMs,
      Value<int> rowid,
    });

final class $$GlobalShortcutsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GlobalShortcutsTable,
          GlobalShortcutRow
        > {
  $$GlobalShortcutsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GlobalShortcutGroupsTable _groupIdTable(_$AppDatabase db) => db
      .globalShortcutGroups
      .createAlias('global_shortcuts__group_id__global_shortcut_groups__id');

  $$GlobalShortcutGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$GlobalShortcutGroupsTableTableManager(
      $_db,
      $_db.globalShortcutGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GlobalShortcutsTableFilterComposer
    extends Composer<_$AppDatabase, $GlobalShortcutsTable> {
  $$GlobalShortcutsTableFilterComposer({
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

  ColumnFilters<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$GlobalShortcutGroupsTableFilterComposer get groupId {
    final $$GlobalShortcutGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.globalShortcutGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GlobalShortcutGroupsTableFilterComposer(
            $db: $db,
            $table: $db.globalShortcutGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GlobalShortcutsTableOrderingComposer
    extends Composer<_$AppDatabase, $GlobalShortcutsTable> {
  $$GlobalShortcutsTableOrderingComposer({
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

  ColumnOrderings<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$GlobalShortcutGroupsTableOrderingComposer get groupId {
    final $$GlobalShortcutGroupsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.globalShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GlobalShortcutGroupsTableOrderingComposer(
                $db: $db,
                $table: $db.globalShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$GlobalShortcutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GlobalShortcutsTable> {
  $$GlobalShortcutsTableAnnotationComposer({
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

  GeneratedColumn<String> get command =>
      $composableBuilder(column: $table.command, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtEpochMs => $composableBuilder(
    column: $table.updatedAtEpochMs,
    builder: (column) => column,
  );

  $$GlobalShortcutGroupsTableAnnotationComposer get groupId {
    final $$GlobalShortcutGroupsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.groupId,
          referencedTable: $db.globalShortcutGroups,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GlobalShortcutGroupsTableAnnotationComposer(
                $db: $db,
                $table: $db.globalShortcutGroups,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$GlobalShortcutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GlobalShortcutsTable,
          GlobalShortcutRow,
          $$GlobalShortcutsTableFilterComposer,
          $$GlobalShortcutsTableOrderingComposer,
          $$GlobalShortcutsTableAnnotationComposer,
          $$GlobalShortcutsTableCreateCompanionBuilder,
          $$GlobalShortcutsTableUpdateCompanionBuilder,
          (GlobalShortcutRow, $$GlobalShortcutsTableReferences),
          GlobalShortcutRow,
          PrefetchHooks Function({bool groupId})
        > {
  $$GlobalShortcutsTableTableManager(
    _$AppDatabase db,
    $GlobalShortcutsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlobalShortcutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlobalShortcutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GlobalShortcutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> command = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> updatedAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GlobalShortcutsCompanion(
                id: id,
                groupId: groupId,
                name: name,
                command: command,
                isFavorite: isFavorite,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                required String name,
                required String command,
                Value<bool> isFavorite = const Value.absent(),
                required int sortOrder,
                required int createdAtEpochMs,
                required int updatedAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => GlobalShortcutsCompanion.insert(
                id: id,
                groupId: groupId,
                name: name,
                command: command,
                isFavorite: isFavorite,
                sortOrder: sortOrder,
                createdAtEpochMs: createdAtEpochMs,
                updatedAtEpochMs: updatedAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GlobalShortcutsTable, GlobalShortcutRow>(table),
                  $$GlobalShortcutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({groupId = false}) {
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
                    if (groupId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.groupId,
                        referencedTable: $$GlobalShortcutsTableReferences
                            ._groupIdTable(db),
                        referencedColumn: $$GlobalShortcutsTableReferences
                            ._groupIdTable(db)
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

typedef $$GlobalShortcutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GlobalShortcutsTable,
      GlobalShortcutRow,
      $$GlobalShortcutsTableFilterComposer,
      $$GlobalShortcutsTableOrderingComposer,
      $$GlobalShortcutsTableAnnotationComposer,
      $$GlobalShortcutsTableCreateCompanionBuilder,
      $$GlobalShortcutsTableUpdateCompanionBuilder,
      (GlobalShortcutRow, $$GlobalShortcutsTableReferences),
      GlobalShortcutRow,
      PrefetchHooks Function({bool groupId})
    >;
typedef $$ProjectCommandHistoryEntriesTableCreateCompanionBuilder =
    ProjectCommandHistoryEntriesCompanion Function({
      required String id,
      required String projectId,
      required String command,
      required int createdAtEpochMs,
      Value<int> rowid,
    });
typedef $$ProjectCommandHistoryEntriesTableUpdateCompanionBuilder =
    ProjectCommandHistoryEntriesCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> command,
      Value<int> createdAtEpochMs,
      Value<int> rowid,
    });

final class $$ProjectCommandHistoryEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProjectCommandHistoryEntriesTable,
          ProjectCommandHistoryRow
        > {
  $$ProjectCommandHistoryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$AppDatabase db) => db.projects
      .createAlias('project_command_history_entries__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectCommandHistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectCommandHistoryEntriesTable> {
  $$ProjectCommandHistoryEntriesTableFilterComposer({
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

  ColumnFilters<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectCommandHistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectCommandHistoryEntriesTable> {
  $$ProjectCommandHistoryEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectCommandHistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectCommandHistoryEntriesTable> {
  $$ProjectCommandHistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get command =>
      $composableBuilder(column: $table.command, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpochMs => $composableBuilder(
    column: $table.createdAtEpochMs,
    builder: (column) => column,
  );

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectCommandHistoryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectCommandHistoryEntriesTable,
          ProjectCommandHistoryRow,
          $$ProjectCommandHistoryEntriesTableFilterComposer,
          $$ProjectCommandHistoryEntriesTableOrderingComposer,
          $$ProjectCommandHistoryEntriesTableAnnotationComposer,
          $$ProjectCommandHistoryEntriesTableCreateCompanionBuilder,
          $$ProjectCommandHistoryEntriesTableUpdateCompanionBuilder,
          (
            ProjectCommandHistoryRow,
            $$ProjectCommandHistoryEntriesTableReferences,
          ),
          ProjectCommandHistoryRow,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectCommandHistoryEntriesTableTableManager(
    _$AppDatabase db,
    $ProjectCommandHistoryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectCommandHistoryEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ProjectCommandHistoryEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProjectCommandHistoryEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> command = const Value.absent(),
                Value<int> createdAtEpochMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectCommandHistoryEntriesCompanion(
                id: id,
                projectId: projectId,
                command: command,
                createdAtEpochMs: createdAtEpochMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String command,
                required int createdAtEpochMs,
                Value<int> rowid = const Value.absent(),
              }) => ProjectCommandHistoryEntriesCompanion.insert(
                id: id,
                projectId: projectId,
                command: command,
                createdAtEpochMs: createdAtEpochMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ProjectCommandHistoryEntriesTable,
                    ProjectCommandHistoryRow
                  >(table),
                  $$ProjectCommandHistoryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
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
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable:
                            $$ProjectCommandHistoryEntriesTableReferences
                                ._projectIdTable(db),
                        referencedColumn:
                            $$ProjectCommandHistoryEntriesTableReferences
                                ._projectIdTable(db)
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

typedef $$ProjectCommandHistoryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectCommandHistoryEntriesTable,
      ProjectCommandHistoryRow,
      $$ProjectCommandHistoryEntriesTableFilterComposer,
      $$ProjectCommandHistoryEntriesTableOrderingComposer,
      $$ProjectCommandHistoryEntriesTableAnnotationComposer,
      $$ProjectCommandHistoryEntriesTableCreateCompanionBuilder,
      $$ProjectCommandHistoryEntriesTableUpdateCompanionBuilder,
      (ProjectCommandHistoryRow, $$ProjectCommandHistoryEntriesTableReferences),
      ProjectCommandHistoryRow,
      PrefetchHooks Function({bool projectId})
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
  $$ProjectsTableTableManager get projects =>
      $$ProjectsTableTableManager(_db, _db.projects);
  $$ProjectNotesTableTableManager get projectNotes =>
      $$ProjectNotesTableTableManager(_db, _db.projectNotes);
  $$ProjectShortcutGroupsTableTableManager get projectShortcutGroups =>
      $$ProjectShortcutGroupsTableTableManager(_db, _db.projectShortcutGroups);
  $$ProjectShortcutsTableTableManager get projectShortcuts =>
      $$ProjectShortcutsTableTableManager(_db, _db.projectShortcuts);
  $$ProjectTemplatesTableTableManager get projectTemplates =>
      $$ProjectTemplatesTableTableManager(_db, _db.projectTemplates);
  $$TemplateShortcutGroupsTableTableManager get templateShortcutGroups =>
      $$TemplateShortcutGroupsTableTableManager(
        _db,
        _db.templateShortcutGroups,
      );
  $$TemplateShortcutsTableTableManager get templateShortcuts =>
      $$TemplateShortcutsTableTableManager(_db, _db.templateShortcuts);
  $$TerminalTabsTableTableManager get terminalTabs =>
      $$TerminalTabsTableTableManager(_db, _db.terminalTabs);
  $$GlobalShortcutGroupsTableTableManager get globalShortcutGroups =>
      $$GlobalShortcutGroupsTableTableManager(_db, _db.globalShortcutGroups);
  $$GlobalShortcutsTableTableManager get globalShortcuts =>
      $$GlobalShortcutsTableTableManager(_db, _db.globalShortcuts);
  $$ProjectCommandHistoryEntriesTableTableManager
  get projectCommandHistoryEntries =>
      $$ProjectCommandHistoryEntriesTableTableManager(
        _db,
        _db.projectCommandHistoryEntries,
      );
}
