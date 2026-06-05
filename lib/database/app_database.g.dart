// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SavedChecklistTableTable extends SavedChecklistTable
    with TableInfo<$SavedChecklistTableTable, SavedChecklistTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedChecklistTableTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _titleKeyMeta = const VerificationMeta(
    'titleKey',
  );
  @override
  late final GeneratedColumn<String> titleKey = GeneratedColumn<String>(
    'title_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionKeyMeta = const VerificationMeta(
    'descriptionKey',
  );
  @override
  late final GeneratedColumn<String> descriptionKey = GeneratedColumn<String>(
    'description_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateId,
    titleKey,
    descriptionKey,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_checklist_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedChecklistTableData> instance, {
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
    if (data.containsKey('title_key')) {
      context.handle(
        _titleKeyMeta,
        titleKey.isAcceptableOrUnknown(data['title_key']!, _titleKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_titleKeyMeta);
    }
    if (data.containsKey('description_key')) {
      context.handle(
        _descriptionKeyMeta,
        descriptionKey.isAcceptableOrUnknown(
          data['description_key']!,
          _descriptionKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionKeyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedChecklistTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedChecklistTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      titleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_key'],
      )!,
      descriptionKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_key'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SavedChecklistTableTable createAlias(String alias) {
    return $SavedChecklistTableTable(attachedDatabase, alias);
  }
}

class SavedChecklistTableData extends DataClass
    implements Insertable<SavedChecklistTableData> {
  final String id;
  final String templateId;
  final String titleKey;
  final String descriptionKey;
  final DateTime createdAt;
  const SavedChecklistTableData({
    required this.id,
    required this.templateId,
    required this.titleKey,
    required this.descriptionKey,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_id'] = Variable<String>(templateId);
    map['title_key'] = Variable<String>(titleKey);
    map['description_key'] = Variable<String>(descriptionKey);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SavedChecklistTableCompanion toCompanion(bool nullToAbsent) {
    return SavedChecklistTableCompanion(
      id: Value(id),
      templateId: Value(templateId),
      titleKey: Value(titleKey),
      descriptionKey: Value(descriptionKey),
      createdAt: Value(createdAt),
    );
  }

  factory SavedChecklistTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedChecklistTableData(
      id: serializer.fromJson<String>(json['id']),
      templateId: serializer.fromJson<String>(json['templateId']),
      titleKey: serializer.fromJson<String>(json['titleKey']),
      descriptionKey: serializer.fromJson<String>(json['descriptionKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateId': serializer.toJson<String>(templateId),
      'titleKey': serializer.toJson<String>(titleKey),
      'descriptionKey': serializer.toJson<String>(descriptionKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SavedChecklistTableData copyWith({
    String? id,
    String? templateId,
    String? titleKey,
    String? descriptionKey,
    DateTime? createdAt,
  }) => SavedChecklistTableData(
    id: id ?? this.id,
    templateId: templateId ?? this.templateId,
    titleKey: titleKey ?? this.titleKey,
    descriptionKey: descriptionKey ?? this.descriptionKey,
    createdAt: createdAt ?? this.createdAt,
  );
  SavedChecklistTableData copyWithCompanion(SavedChecklistTableCompanion data) {
    return SavedChecklistTableData(
      id: data.id.present ? data.id.value : this.id,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      titleKey: data.titleKey.present ? data.titleKey.value : this.titleKey,
      descriptionKey: data.descriptionKey.present
          ? data.descriptionKey.value
          : this.descriptionKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedChecklistTableData(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('titleKey: $titleKey, ')
          ..write('descriptionKey: $descriptionKey, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, templateId, titleKey, descriptionKey, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedChecklistTableData &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.titleKey == this.titleKey &&
          other.descriptionKey == this.descriptionKey &&
          other.createdAt == this.createdAt);
}

class SavedChecklistTableCompanion
    extends UpdateCompanion<SavedChecklistTableData> {
  final Value<String> id;
  final Value<String> templateId;
  final Value<String> titleKey;
  final Value<String> descriptionKey;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SavedChecklistTableCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.titleKey = const Value.absent(),
    this.descriptionKey = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedChecklistTableCompanion.insert({
    required String id,
    required String templateId,
    required String titleKey,
    required String descriptionKey,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateId = Value(templateId),
       titleKey = Value(titleKey),
       descriptionKey = Value(descriptionKey),
       createdAt = Value(createdAt);
  static Insertable<SavedChecklistTableData> custom({
    Expression<String>? id,
    Expression<String>? templateId,
    Expression<String>? titleKey,
    Expression<String>? descriptionKey,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (titleKey != null) 'title_key': titleKey,
      if (descriptionKey != null) 'description_key': descriptionKey,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedChecklistTableCompanion copyWith({
    Value<String>? id,
    Value<String>? templateId,
    Value<String>? titleKey,
    Value<String>? descriptionKey,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SavedChecklistTableCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      titleKey: titleKey ?? this.titleKey,
      descriptionKey: descriptionKey ?? this.descriptionKey,
      createdAt: createdAt ?? this.createdAt,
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
    if (titleKey.present) {
      map['title_key'] = Variable<String>(titleKey.value);
    }
    if (descriptionKey.present) {
      map['description_key'] = Variable<String>(descriptionKey.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedChecklistTableCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('titleKey: $titleKey, ')
          ..write('descriptionKey: $descriptionKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChecklistItemTableTable extends ChecklistItemTable
    with TableInfo<$ChecklistItemTableTable, ChecklistItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChecklistItemTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checklistIdMeta = const VerificationMeta(
    'checklistId',
  );
  @override
  late final GeneratedColumn<String> checklistId = GeneratedColumn<String>(
    'checklist_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textKeyMeta = const VerificationMeta(
    'textKey',
  );
  @override
  late final GeneratedColumn<String> textKey = GeneratedColumn<String>(
    'text_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCheckMeta = const VerificationMeta(
    'isCheck',
  );
  @override
  late final GeneratedColumn<bool> isCheck = GeneratedColumn<bool>(
    'is_check',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_check" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, checklistId, textKey, isCheck];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'checklist_item_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChecklistItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('checklist_id')) {
      context.handle(
        _checklistIdMeta,
        checklistId.isAcceptableOrUnknown(
          data['checklist_id']!,
          _checklistIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_checklistIdMeta);
    }
    if (data.containsKey('text_key')) {
      context.handle(
        _textKeyMeta,
        textKey.isAcceptableOrUnknown(data['text_key']!, _textKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_textKeyMeta);
    }
    if (data.containsKey('is_check')) {
      context.handle(
        _isCheckMeta,
        isCheck.isAcceptableOrUnknown(data['is_check']!, _isCheckMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id, checklistId};
  @override
  ChecklistItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChecklistItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      checklistId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checklist_id'],
      )!,
      textKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_key'],
      )!,
      isCheck: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_check'],
      )!,
    );
  }

  @override
  $ChecklistItemTableTable createAlias(String alias) {
    return $ChecklistItemTableTable(attachedDatabase, alias);
  }
}

class ChecklistItemTableData extends DataClass
    implements Insertable<ChecklistItemTableData> {
  final String id;
  final String checklistId;
  final String textKey;
  final bool isCheck;
  const ChecklistItemTableData({
    required this.id,
    required this.checklistId,
    required this.textKey,
    required this.isCheck,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['checklist_id'] = Variable<String>(checklistId);
    map['text_key'] = Variable<String>(textKey);
    map['is_check'] = Variable<bool>(isCheck);
    return map;
  }

  ChecklistItemTableCompanion toCompanion(bool nullToAbsent) {
    return ChecklistItemTableCompanion(
      id: Value(id),
      checklistId: Value(checklistId),
      textKey: Value(textKey),
      isCheck: Value(isCheck),
    );
  }

  factory ChecklistItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChecklistItemTableData(
      id: serializer.fromJson<String>(json['id']),
      checklistId: serializer.fromJson<String>(json['checklistId']),
      textKey: serializer.fromJson<String>(json['textKey']),
      isCheck: serializer.fromJson<bool>(json['isCheck']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'checklistId': serializer.toJson<String>(checklistId),
      'textKey': serializer.toJson<String>(textKey),
      'isCheck': serializer.toJson<bool>(isCheck),
    };
  }

  ChecklistItemTableData copyWith({
    String? id,
    String? checklistId,
    String? textKey,
    bool? isCheck,
  }) => ChecklistItemTableData(
    id: id ?? this.id,
    checklistId: checklistId ?? this.checklistId,
    textKey: textKey ?? this.textKey,
    isCheck: isCheck ?? this.isCheck,
  );
  ChecklistItemTableData copyWithCompanion(ChecklistItemTableCompanion data) {
    return ChecklistItemTableData(
      id: data.id.present ? data.id.value : this.id,
      checklistId: data.checklistId.present
          ? data.checklistId.value
          : this.checklistId,
      textKey: data.textKey.present ? data.textKey.value : this.textKey,
      isCheck: data.isCheck.present ? data.isCheck.value : this.isCheck,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItemTableData(')
          ..write('id: $id, ')
          ..write('checklistId: $checklistId, ')
          ..write('textKey: $textKey, ')
          ..write('isCheck: $isCheck')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, checklistId, textKey, isCheck);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChecklistItemTableData &&
          other.id == this.id &&
          other.checklistId == this.checklistId &&
          other.textKey == this.textKey &&
          other.isCheck == this.isCheck);
}

class ChecklistItemTableCompanion
    extends UpdateCompanion<ChecklistItemTableData> {
  final Value<String> id;
  final Value<String> checklistId;
  final Value<String> textKey;
  final Value<bool> isCheck;
  final Value<int> rowid;
  const ChecklistItemTableCompanion({
    this.id = const Value.absent(),
    this.checklistId = const Value.absent(),
    this.textKey = const Value.absent(),
    this.isCheck = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChecklistItemTableCompanion.insert({
    required String id,
    required String checklistId,
    required String textKey,
    this.isCheck = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       checklistId = Value(checklistId),
       textKey = Value(textKey);
  static Insertable<ChecklistItemTableData> custom({
    Expression<String>? id,
    Expression<String>? checklistId,
    Expression<String>? textKey,
    Expression<bool>? isCheck,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (checklistId != null) 'checklist_id': checklistId,
      if (textKey != null) 'text_key': textKey,
      if (isCheck != null) 'is_check': isCheck,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChecklistItemTableCompanion copyWith({
    Value<String>? id,
    Value<String>? checklistId,
    Value<String>? textKey,
    Value<bool>? isCheck,
    Value<int>? rowid,
  }) {
    return ChecklistItemTableCompanion(
      id: id ?? this.id,
      checklistId: checklistId ?? this.checklistId,
      textKey: textKey ?? this.textKey,
      isCheck: isCheck ?? this.isCheck,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (checklistId.present) {
      map['checklist_id'] = Variable<String>(checklistId.value);
    }
    if (textKey.present) {
      map['text_key'] = Variable<String>(textKey.value);
    }
    if (isCheck.present) {
      map['is_check'] = Variable<bool>(isCheck.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChecklistItemTableCompanion(')
          ..write('id: $id, ')
          ..write('checklistId: $checklistId, ')
          ..write('textKey: $textKey, ')
          ..write('isCheck: $isCheck, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SavedChecklistTableTable savedChecklistTable =
      $SavedChecklistTableTable(this);
  late final $ChecklistItemTableTable checklistItemTable =
      $ChecklistItemTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    savedChecklistTable,
    checklistItemTable,
  ];
}

typedef $$SavedChecklistTableTableCreateCompanionBuilder =
    SavedChecklistTableCompanion Function({
      required String id,
      required String templateId,
      required String titleKey,
      required String descriptionKey,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$SavedChecklistTableTableUpdateCompanionBuilder =
    SavedChecklistTableCompanion Function({
      Value<String> id,
      Value<String> templateId,
      Value<String> titleKey,
      Value<String> descriptionKey,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$SavedChecklistTableTableFilterComposer
    extends Composer<_$AppDatabase, $SavedChecklistTableTable> {
  $$SavedChecklistTableTableFilterComposer({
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

  ColumnFilters<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleKey => $composableBuilder(
    column: $table.titleKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionKey => $composableBuilder(
    column: $table.descriptionKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedChecklistTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedChecklistTableTable> {
  $$SavedChecklistTableTableOrderingComposer({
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

  ColumnOrderings<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleKey => $composableBuilder(
    column: $table.titleKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionKey => $composableBuilder(
    column: $table.descriptionKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedChecklistTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedChecklistTableTable> {
  $$SavedChecklistTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titleKey =>
      $composableBuilder(column: $table.titleKey, builder: (column) => column);

  GeneratedColumn<String> get descriptionKey => $composableBuilder(
    column: $table.descriptionKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SavedChecklistTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedChecklistTableTable,
          SavedChecklistTableData,
          $$SavedChecklistTableTableFilterComposer,
          $$SavedChecklistTableTableOrderingComposer,
          $$SavedChecklistTableTableAnnotationComposer,
          $$SavedChecklistTableTableCreateCompanionBuilder,
          $$SavedChecklistTableTableUpdateCompanionBuilder,
          (
            SavedChecklistTableData,
            BaseReferences<
              _$AppDatabase,
              $SavedChecklistTableTable,
              SavedChecklistTableData
            >,
          ),
          SavedChecklistTableData,
          PrefetchHooks Function()
        > {
  $$SavedChecklistTableTableTableManager(
    _$AppDatabase db,
    $SavedChecklistTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedChecklistTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedChecklistTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SavedChecklistTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> titleKey = const Value.absent(),
                Value<String> descriptionKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedChecklistTableCompanion(
                id: id,
                templateId: templateId,
                titleKey: titleKey,
                descriptionKey: descriptionKey,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateId,
                required String titleKey,
                required String descriptionKey,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SavedChecklistTableCompanion.insert(
                id: id,
                templateId: templateId,
                titleKey: titleKey,
                descriptionKey: descriptionKey,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedChecklistTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedChecklistTableTable,
      SavedChecklistTableData,
      $$SavedChecklistTableTableFilterComposer,
      $$SavedChecklistTableTableOrderingComposer,
      $$SavedChecklistTableTableAnnotationComposer,
      $$SavedChecklistTableTableCreateCompanionBuilder,
      $$SavedChecklistTableTableUpdateCompanionBuilder,
      (
        SavedChecklistTableData,
        BaseReferences<
          _$AppDatabase,
          $SavedChecklistTableTable,
          SavedChecklistTableData
        >,
      ),
      SavedChecklistTableData,
      PrefetchHooks Function()
    >;
typedef $$ChecklistItemTableTableCreateCompanionBuilder =
    ChecklistItemTableCompanion Function({
      required String id,
      required String checklistId,
      required String textKey,
      Value<bool> isCheck,
      Value<int> rowid,
    });
typedef $$ChecklistItemTableTableUpdateCompanionBuilder =
    ChecklistItemTableCompanion Function({
      Value<String> id,
      Value<String> checklistId,
      Value<String> textKey,
      Value<bool> isCheck,
      Value<int> rowid,
    });

class $$ChecklistItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $ChecklistItemTableTable> {
  $$ChecklistItemTableTableFilterComposer({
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

  ColumnFilters<String> get checklistId => $composableBuilder(
    column: $table.checklistId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textKey => $composableBuilder(
    column: $table.textKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCheck => $composableBuilder(
    column: $table.isCheck,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChecklistItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ChecklistItemTableTable> {
  $$ChecklistItemTableTableOrderingComposer({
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

  ColumnOrderings<String> get checklistId => $composableBuilder(
    column: $table.checklistId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textKey => $composableBuilder(
    column: $table.textKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCheck => $composableBuilder(
    column: $table.isCheck,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChecklistItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChecklistItemTableTable> {
  $$ChecklistItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get checklistId => $composableBuilder(
    column: $table.checklistId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get textKey =>
      $composableBuilder(column: $table.textKey, builder: (column) => column);

  GeneratedColumn<bool> get isCheck =>
      $composableBuilder(column: $table.isCheck, builder: (column) => column);
}

class $$ChecklistItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChecklistItemTableTable,
          ChecklistItemTableData,
          $$ChecklistItemTableTableFilterComposer,
          $$ChecklistItemTableTableOrderingComposer,
          $$ChecklistItemTableTableAnnotationComposer,
          $$ChecklistItemTableTableCreateCompanionBuilder,
          $$ChecklistItemTableTableUpdateCompanionBuilder,
          (
            ChecklistItemTableData,
            BaseReferences<
              _$AppDatabase,
              $ChecklistItemTableTable,
              ChecklistItemTableData
            >,
          ),
          ChecklistItemTableData,
          PrefetchHooks Function()
        > {
  $$ChecklistItemTableTableTableManager(
    _$AppDatabase db,
    $ChecklistItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChecklistItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChecklistItemTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChecklistItemTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> checklistId = const Value.absent(),
                Value<String> textKey = const Value.absent(),
                Value<bool> isCheck = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemTableCompanion(
                id: id,
                checklistId: checklistId,
                textKey: textKey,
                isCheck: isCheck,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String checklistId,
                required String textKey,
                Value<bool> isCheck = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChecklistItemTableCompanion.insert(
                id: id,
                checklistId: checklistId,
                textKey: textKey,
                isCheck: isCheck,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChecklistItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChecklistItemTableTable,
      ChecklistItemTableData,
      $$ChecklistItemTableTableFilterComposer,
      $$ChecklistItemTableTableOrderingComposer,
      $$ChecklistItemTableTableAnnotationComposer,
      $$ChecklistItemTableTableCreateCompanionBuilder,
      $$ChecklistItemTableTableUpdateCompanionBuilder,
      (
        ChecklistItemTableData,
        BaseReferences<
          _$AppDatabase,
          $ChecklistItemTableTable,
          ChecklistItemTableData
        >,
      ),
      ChecklistItemTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SavedChecklistTableTableTableManager get savedChecklistTable =>
      $$SavedChecklistTableTableTableManager(_db, _db.savedChecklistTable);
  $$ChecklistItemTableTableTableManager get checklistItemTable =>
      $$ChecklistItemTableTableTableManager(_db, _db.checklistItemTable);
}
