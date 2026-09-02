// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $NoteEntriesTable extends NoteEntries
    with TableInfo<$NoteEntriesTable, NoteEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NoteEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeIdMeta = const VerificationMeta('typeId');
  @override
  late final GeneratedColumn<String> typeId = GeneratedColumn<String>(
    'type_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('notes'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bodyDeltaMeta = const VerificationMeta(
    'bodyDelta',
  );
  @override
  late final GeneratedColumn<String> bodyDelta = GeneratedColumn<String>(
    'body_delta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(emptyQuillDeltaJson),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    typeId,
    title,
    body,
    bodyDelta,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'note_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<NoteEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type_id')) {
      context.handle(
        _typeIdMeta,
        typeId.isAcceptableOrUnknown(data['type_id']!, _typeIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('body_delta')) {
      context.handle(
        _bodyDeltaMeta,
        bodyDelta.isAcceptableOrUnknown(data['body_delta']!, _bodyDeltaMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NoteEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NoteEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      typeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      bodyDelta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_delta'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NoteEntriesTable createAlias(String alias) {
    return $NoteEntriesTable(attachedDatabase, alias);
  }
}

class NoteEntry extends DataClass implements Insertable<NoteEntry> {
  final String id;
  final String typeId;
  final String title;

  /// Plain-text mirror of [bodyDelta], kept in sync on every save. Used for
  /// tile previews and search — nothing reads formatting from this.
  final String body;

  /// The note body as a Quill Delta (JSON-encoded), preserving per-range
  /// formatting such as font size.
  final String bodyDelta;
  final DateTime updatedAt;
  const NoteEntry({
    required this.id,
    required this.typeId,
    required this.title,
    required this.body,
    required this.bodyDelta,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type_id'] = Variable<String>(typeId);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['body_delta'] = Variable<String>(bodyDelta);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NoteEntriesCompanion toCompanion(bool nullToAbsent) {
    return NoteEntriesCompanion(
      id: Value(id),
      typeId: Value(typeId),
      title: Value(title),
      body: Value(body),
      bodyDelta: Value(bodyDelta),
      updatedAt: Value(updatedAt),
    );
  }

  factory NoteEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NoteEntry(
      id: serializer.fromJson<String>(json['id']),
      typeId: serializer.fromJson<String>(json['typeId']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      bodyDelta: serializer.fromJson<String>(json['bodyDelta']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'typeId': serializer.toJson<String>(typeId),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'bodyDelta': serializer.toJson<String>(bodyDelta),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NoteEntry copyWith({
    String? id,
    String? typeId,
    String? title,
    String? body,
    String? bodyDelta,
    DateTime? updatedAt,
  }) => NoteEntry(
    id: id ?? this.id,
    typeId: typeId ?? this.typeId,
    title: title ?? this.title,
    body: body ?? this.body,
    bodyDelta: bodyDelta ?? this.bodyDelta,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  NoteEntry copyWithCompanion(NoteEntriesCompanion data) {
    return NoteEntry(
      id: data.id.present ? data.id.value : this.id,
      typeId: data.typeId.present ? data.typeId.value : this.typeId,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      bodyDelta: data.bodyDelta.present ? data.bodyDelta.value : this.bodyDelta,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NoteEntry(')
          ..write('id: $id, ')
          ..write('typeId: $typeId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('bodyDelta: $bodyDelta, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, typeId, title, body, bodyDelta, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NoteEntry &&
          other.id == this.id &&
          other.typeId == this.typeId &&
          other.title == this.title &&
          other.body == this.body &&
          other.bodyDelta == this.bodyDelta &&
          other.updatedAt == this.updatedAt);
}

class NoteEntriesCompanion extends UpdateCompanion<NoteEntry> {
  final Value<String> id;
  final Value<String> typeId;
  final Value<String> title;
  final Value<String> body;
  final Value<String> bodyDelta;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NoteEntriesCompanion({
    this.id = const Value.absent(),
    this.typeId = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.bodyDelta = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NoteEntriesCompanion.insert({
    required String id,
    this.typeId = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.bodyDelta = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<NoteEntry> custom({
    Expression<String>? id,
    Expression<String>? typeId,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? bodyDelta,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (typeId != null) 'type_id': typeId,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (bodyDelta != null) 'body_delta': bodyDelta,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NoteEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? typeId,
    Value<String>? title,
    Value<String>? body,
    Value<String>? bodyDelta,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return NoteEntriesCompanion(
      id: id ?? this.id,
      typeId: typeId ?? this.typeId,
      title: title ?? this.title,
      body: body ?? this.body,
      bodyDelta: bodyDelta ?? this.bodyDelta,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (typeId.present) {
      map['type_id'] = Variable<String>(typeId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (bodyDelta.present) {
      map['body_delta'] = Variable<String>(bodyDelta.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NoteEntriesCompanion(')
          ..write('id: $id, ')
          ..write('typeId: $typeId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('bodyDelta: $bodyDelta, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ListEntriesTable extends ListEntries
    with TableInfo<$ListEntriesTable, ListEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _itemsJsonMeta = const VerificationMeta(
    'itemsJson',
  );
  @override
  late final GeneratedColumn<String> itemsJson = GeneratedColumn<String>(
    'items_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, itemsJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'list_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('items_json')) {
      context.handle(
        _itemsJsonMeta,
        itemsJson.isAcceptableOrUnknown(data['items_json']!, _itemsJsonMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      itemsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}items_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ListEntriesTable createAlias(String alias) {
    return $ListEntriesTable(attachedDatabase, alias);
  }
}

class ListEntry extends DataClass implements Insertable<ListEntry> {
  final String id;
  final String title;
  final String itemsJson;
  final DateTime updatedAt;
  const ListEntry({
    required this.id,
    required this.title,
    required this.itemsJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['items_json'] = Variable<String>(itemsJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ListEntriesCompanion toCompanion(bool nullToAbsent) {
    return ListEntriesCompanion(
      id: Value(id),
      title: Value(title),
      itemsJson: Value(itemsJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory ListEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      itemsJson: serializer.fromJson<String>(json['itemsJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'itemsJson': serializer.toJson<String>(itemsJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ListEntry copyWith({
    String? id,
    String? title,
    String? itemsJson,
    DateTime? updatedAt,
  }) => ListEntry(
    id: id ?? this.id,
    title: title ?? this.title,
    itemsJson: itemsJson ?? this.itemsJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ListEntry copyWithCompanion(ListEntriesCompanion data) {
    return ListEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      itemsJson: data.itemsJson.present ? data.itemsJson.value : this.itemsJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, itemsJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.itemsJson == this.itemsJson &&
          other.updatedAt == this.updatedAt);
}

class ListEntriesCompanion extends UpdateCompanion<ListEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> itemsJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ListEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.itemsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ListEntriesCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    this.itemsJson = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<ListEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? itemsJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (itemsJson != null) 'items_json': itemsJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ListEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? itemsJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ListEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      itemsJson: itemsJson ?? this.itemsJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (itemsJson.present) {
      map['items_json'] = Variable<String>(itemsJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotebookEntriesTable extends NotebookEntries
    with TableInfo<$NotebookEntriesTable, NotebookEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotebookEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notebook_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotebookEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotebookEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotebookEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NotebookEntriesTable createAlias(String alias) {
    return $NotebookEntriesTable(attachedDatabase, alias);
  }
}

class NotebookEntry extends DataClass implements Insertable<NotebookEntry> {
  final String id;
  final String title;
  final DateTime updatedAt;
  const NotebookEntry({
    required this.id,
    required this.title,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NotebookEntriesCompanion toCompanion(bool nullToAbsent) {
    return NotebookEntriesCompanion(
      id: Value(id),
      title: Value(title),
      updatedAt: Value(updatedAt),
    );
  }

  factory NotebookEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotebookEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NotebookEntry copyWith({String? id, String? title, DateTime? updatedAt}) =>
      NotebookEntry(
        id: id ?? this.id,
        title: title ?? this.title,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  NotebookEntry copyWithCompanion(NotebookEntriesCompanion data) {
    return NotebookEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotebookEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotebookEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.updatedAt == this.updatedAt);
}

class NotebookEntriesCompanion extends UpdateCompanion<NotebookEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NotebookEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotebookEntriesCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<NotebookEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotebookEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return NotebookEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotebookEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotebookPagesTable extends NotebookPages
    with TableInfo<$NotebookPagesTable, NotebookPage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotebookPagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notebookIdMeta = const VerificationMeta(
    'notebookId',
  );
  @override
  late final GeneratedColumn<String> notebookId = GeneratedColumn<String>(
    'notebook_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    notebookId,
    title,
    body,
    position,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notebook_pages';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotebookPage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('notebook_id')) {
      context.handle(
        _notebookIdMeta,
        notebookId.isAcceptableOrUnknown(data['notebook_id']!, _notebookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_notebookIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotebookPage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotebookPage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      notebookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notebook_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NotebookPagesTable createAlias(String alias) {
    return $NotebookPagesTable(attachedDatabase, alias);
  }
}

class NotebookPage extends DataClass implements Insertable<NotebookPage> {
  final String id;
  final String notebookId;
  final String title;
  final String body;
  final int position;
  final DateTime updatedAt;
  const NotebookPage({
    required this.id,
    required this.notebookId,
    required this.title,
    required this.body,
    required this.position,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['notebook_id'] = Variable<String>(notebookId);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['position'] = Variable<int>(position);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NotebookPagesCompanion toCompanion(bool nullToAbsent) {
    return NotebookPagesCompanion(
      id: Value(id),
      notebookId: Value(notebookId),
      title: Value(title),
      body: Value(body),
      position: Value(position),
      updatedAt: Value(updatedAt),
    );
  }

  factory NotebookPage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotebookPage(
      id: serializer.fromJson<String>(json['id']),
      notebookId: serializer.fromJson<String>(json['notebookId']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      position: serializer.fromJson<int>(json['position']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'notebookId': serializer.toJson<String>(notebookId),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'position': serializer.toJson<int>(position),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NotebookPage copyWith({
    String? id,
    String? notebookId,
    String? title,
    String? body,
    int? position,
    DateTime? updatedAt,
  }) => NotebookPage(
    id: id ?? this.id,
    notebookId: notebookId ?? this.notebookId,
    title: title ?? this.title,
    body: body ?? this.body,
    position: position ?? this.position,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  NotebookPage copyWithCompanion(NotebookPagesCompanion data) {
    return NotebookPage(
      id: data.id.present ? data.id.value : this.id,
      notebookId: data.notebookId.present
          ? data.notebookId.value
          : this.notebookId,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      position: data.position.present ? data.position.value : this.position,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotebookPage(')
          ..write('id: $id, ')
          ..write('notebookId: $notebookId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('position: $position, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, notebookId, title, body, position, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotebookPage &&
          other.id == this.id &&
          other.notebookId == this.notebookId &&
          other.title == this.title &&
          other.body == this.body &&
          other.position == this.position &&
          other.updatedAt == this.updatedAt);
}

class NotebookPagesCompanion extends UpdateCompanion<NotebookPage> {
  final Value<String> id;
  final Value<String> notebookId;
  final Value<String> title;
  final Value<String> body;
  final Value<int> position;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NotebookPagesCompanion({
    this.id = const Value.absent(),
    this.notebookId = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.position = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotebookPagesCompanion.insert({
    required String id,
    required String notebookId,
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.position = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       notebookId = Value(notebookId),
       updatedAt = Value(updatedAt);
  static Insertable<NotebookPage> custom({
    Expression<String>? id,
    Expression<String>? notebookId,
    Expression<String>? title,
    Expression<String>? body,
    Expression<int>? position,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (notebookId != null) 'notebook_id': notebookId,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (position != null) 'position': position,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotebookPagesCompanion copyWith({
    Value<String>? id,
    Value<String>? notebookId,
    Value<String>? title,
    Value<String>? body,
    Value<int>? position,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return NotebookPagesCompanion(
      id: id ?? this.id,
      notebookId: notebookId ?? this.notebookId,
      title: title ?? this.title,
      body: body ?? this.body,
      position: position ?? this.position,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (notebookId.present) {
      map['notebook_id'] = Variable<String>(notebookId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotebookPagesCompanion(')
          ..write('id: $id, ')
          ..write('notebookId: $notebookId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('position: $position, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CodeEntriesTable extends CodeEntries
    with TableInfo<$CodeEntriesTable, CodeEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CodeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('plaintext'),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, language, body, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'code_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CodeEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CodeEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CodeEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CodeEntriesTable createAlias(String alias) {
    return $CodeEntriesTable(attachedDatabase, alias);
  }
}

class CodeEntry extends DataClass implements Insertable<CodeEntry> {
  final String id;
  final String title;
  final String language;
  final String body;
  final DateTime updatedAt;
  const CodeEntry({
    required this.id,
    required this.title,
    required this.language,
    required this.body,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['language'] = Variable<String>(language);
    map['body'] = Variable<String>(body);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CodeEntriesCompanion toCompanion(bool nullToAbsent) {
    return CodeEntriesCompanion(
      id: Value(id),
      title: Value(title),
      language: Value(language),
      body: Value(body),
      updatedAt: Value(updatedAt),
    );
  }

  factory CodeEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CodeEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      language: serializer.fromJson<String>(json['language']),
      body: serializer.fromJson<String>(json['body']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'language': serializer.toJson<String>(language),
      'body': serializer.toJson<String>(body),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CodeEntry copyWith({
    String? id,
    String? title,
    String? language,
    String? body,
    DateTime? updatedAt,
  }) => CodeEntry(
    id: id ?? this.id,
    title: title ?? this.title,
    language: language ?? this.language,
    body: body ?? this.body,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CodeEntry copyWithCompanion(CodeEntriesCompanion data) {
    return CodeEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      language: data.language.present ? data.language.value : this.language,
      body: data.body.present ? data.body.value : this.body,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CodeEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('language: $language, ')
          ..write('body: $body, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, language, body, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CodeEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.language == this.language &&
          other.body == this.body &&
          other.updatedAt == this.updatedAt);
}

class CodeEntriesCompanion extends UpdateCompanion<CodeEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> language;
  final Value<String> body;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CodeEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.language = const Value.absent(),
    this.body = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CodeEntriesCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    this.language = const Value.absent(),
    this.body = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<CodeEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? language,
    Expression<String>? body,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (language != null) 'language': language,
      if (body != null) 'body': body,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CodeEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? language,
    Value<String>? body,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CodeEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      language: language ?? this.language,
      body: body ?? this.body,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CodeEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('language: $language, ')
          ..write('body: $body, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SketchEntriesTable extends SketchEntries
    with TableInfo<$SketchEntriesTable, SketchEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SketchEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sketchJsonMeta = const VerificationMeta(
    'sketchJson',
  );
  @override
  late final GeneratedColumn<String> sketchJson = GeneratedColumn<String>(
    'sketch_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{"lines":[]}'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, sketchJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sketch_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SketchEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('sketch_json')) {
      context.handle(
        _sketchJsonMeta,
        sketchJson.isAcceptableOrUnknown(data['sketch_json']!, _sketchJsonMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SketchEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SketchEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      sketchJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sketch_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SketchEntriesTable createAlias(String alias) {
    return $SketchEntriesTable(attachedDatabase, alias);
  }
}

class SketchEntry extends DataClass implements Insertable<SketchEntry> {
  final String id;
  final String title;
  final String sketchJson;
  final DateTime updatedAt;
  const SketchEntry({
    required this.id,
    required this.title,
    required this.sketchJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['sketch_json'] = Variable<String>(sketchJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SketchEntriesCompanion toCompanion(bool nullToAbsent) {
    return SketchEntriesCompanion(
      id: Value(id),
      title: Value(title),
      sketchJson: Value(sketchJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory SketchEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SketchEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      sketchJson: serializer.fromJson<String>(json['sketchJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'sketchJson': serializer.toJson<String>(sketchJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SketchEntry copyWith({
    String? id,
    String? title,
    String? sketchJson,
    DateTime? updatedAt,
  }) => SketchEntry(
    id: id ?? this.id,
    title: title ?? this.title,
    sketchJson: sketchJson ?? this.sketchJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SketchEntry copyWithCompanion(SketchEntriesCompanion data) {
    return SketchEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      sketchJson: data.sketchJson.present
          ? data.sketchJson.value
          : this.sketchJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SketchEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('sketchJson: $sketchJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, sketchJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SketchEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.sketchJson == this.sketchJson &&
          other.updatedAt == this.updatedAt);
}

class SketchEntriesCompanion extends UpdateCompanion<SketchEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> sketchJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SketchEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.sketchJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SketchEntriesCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    this.sketchJson = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<SketchEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? sketchJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (sketchJson != null) 'sketch_json': sketchJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SketchEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? sketchJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SketchEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      sketchJson: sketchJson ?? this.sketchJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (sketchJson.present) {
      map['sketch_json'] = Variable<String>(sketchJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SketchEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('sketchJson: $sketchJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VoiceEntriesTable extends VoiceEntries
    with TableInfo<$VoiceEntriesTable, VoiceEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoiceEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, durationMs, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voice_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoiceEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoiceEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VoiceEntriesTable createAlias(String alias) {
    return $VoiceEntriesTable(attachedDatabase, alias);
  }
}

class VoiceEntry extends DataClass implements Insertable<VoiceEntry> {
  final String id;
  final String title;
  final int durationMs;
  final DateTime updatedAt;
  const VoiceEntry({
    required this.id,
    required this.title,
    required this.durationMs,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['duration_ms'] = Variable<int>(durationMs);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VoiceEntriesCompanion toCompanion(bool nullToAbsent) {
    return VoiceEntriesCompanion(
      id: Value(id),
      title: Value(title),
      durationMs: Value(durationMs),
      updatedAt: Value(updatedAt),
    );
  }

  factory VoiceEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'durationMs': serializer.toJson<int>(durationMs),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VoiceEntry copyWith({
    String? id,
    String? title,
    int? durationMs,
    DateTime? updatedAt,
  }) => VoiceEntry(
    id: id ?? this.id,
    title: title ?? this.title,
    durationMs: durationMs ?? this.durationMs,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VoiceEntry copyWithCompanion(VoiceEntriesCompanion data) {
    return VoiceEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('durationMs: $durationMs, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, durationMs, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.durationMs == this.durationMs &&
          other.updatedAt == this.updatedAt);
}

class VoiceEntriesCompanion extends UpdateCompanion<VoiceEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> durationMs;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const VoiceEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoiceEntriesCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    this.durationMs = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<VoiceEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? durationMs,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (durationMs != null) 'duration_ms': durationMs,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoiceEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? durationMs,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return VoiceEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      durationMs: durationMs ?? this.durationMs,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoiceEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('durationMs: $durationMs, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuickFontColorsTable extends QuickFontColors
    with TableInfo<$QuickFontColorsTable, QuickFontColor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuickFontColorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [slot, colorHex];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quick_font_colors';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuickFontColor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    } else if (isInserting) {
      context.missing(_colorHexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slot};
  @override
  QuickFontColor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuickFontColor(
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
    );
  }

  @override
  $QuickFontColorsTable createAlias(String alias) {
    return $QuickFontColorsTable(attachedDatabase, alias);
  }
}

class QuickFontColor extends DataClass implements Insertable<QuickFontColor> {
  final int slot;
  final String colorHex;
  const QuickFontColor({required this.slot, required this.colorHex});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['slot'] = Variable<int>(slot);
    map['color_hex'] = Variable<String>(colorHex);
    return map;
  }

  QuickFontColorsCompanion toCompanion(bool nullToAbsent) {
    return QuickFontColorsCompanion(
      slot: Value(slot),
      colorHex: Value(colorHex),
    );
  }

  factory QuickFontColor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuickFontColor(
      slot: serializer.fromJson<int>(json['slot']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'slot': serializer.toJson<int>(slot),
      'colorHex': serializer.toJson<String>(colorHex),
    };
  }

  QuickFontColor copyWith({int? slot, String? colorHex}) => QuickFontColor(
    slot: slot ?? this.slot,
    colorHex: colorHex ?? this.colorHex,
  );
  QuickFontColor copyWithCompanion(QuickFontColorsCompanion data) {
    return QuickFontColor(
      slot: data.slot.present ? data.slot.value : this.slot,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuickFontColor(')
          ..write('slot: $slot, ')
          ..write('colorHex: $colorHex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(slot, colorHex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuickFontColor &&
          other.slot == this.slot &&
          other.colorHex == this.colorHex);
}

class QuickFontColorsCompanion extends UpdateCompanion<QuickFontColor> {
  final Value<int> slot;
  final Value<String> colorHex;
  const QuickFontColorsCompanion({
    this.slot = const Value.absent(),
    this.colorHex = const Value.absent(),
  });
  QuickFontColorsCompanion.insert({
    this.slot = const Value.absent(),
    required String colorHex,
  }) : colorHex = Value(colorHex);
  static Insertable<QuickFontColor> custom({
    Expression<int>? slot,
    Expression<String>? colorHex,
  }) {
    return RawValuesInsertable({
      if (slot != null) 'slot': slot,
      if (colorHex != null) 'color_hex': colorHex,
    });
  }

  QuickFontColorsCompanion copyWith({
    Value<int>? slot,
    Value<String>? colorHex,
  }) {
    return QuickFontColorsCompanion(
      slot: slot ?? this.slot,
      colorHex: colorHex ?? this.colorHex,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuickFontColorsCompanion(')
          ..write('slot: $slot, ')
          ..write('colorHex: $colorHex')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NoteEntriesTable noteEntries = $NoteEntriesTable(this);
  late final $ListEntriesTable listEntries = $ListEntriesTable(this);
  late final $NotebookEntriesTable notebookEntries = $NotebookEntriesTable(
    this,
  );
  late final $NotebookPagesTable notebookPages = $NotebookPagesTable(this);
  late final $CodeEntriesTable codeEntries = $CodeEntriesTable(this);
  late final $SketchEntriesTable sketchEntries = $SketchEntriesTable(this);
  late final $VoiceEntriesTable voiceEntries = $VoiceEntriesTable(this);
  late final $QuickFontColorsTable quickFontColors = $QuickFontColorsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    noteEntries,
    listEntries,
    notebookEntries,
    notebookPages,
    codeEntries,
    sketchEntries,
    voiceEntries,
    quickFontColors,
  ];
}

typedef $$NoteEntriesTableCreateCompanionBuilder =
    NoteEntriesCompanion Function({
      required String id,
      Value<String> typeId,
      Value<String> title,
      Value<String> body,
      Value<String> bodyDelta,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$NoteEntriesTableUpdateCompanionBuilder =
    NoteEntriesCompanion Function({
      Value<String> id,
      Value<String> typeId,
      Value<String> title,
      Value<String> body,
      Value<String> bodyDelta,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$NoteEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $NoteEntriesTable> {
  $$NoteEntriesTableFilterComposer({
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

  ColumnFilters<String> get typeId => $composableBuilder(
    column: $table.typeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyDelta => $composableBuilder(
    column: $table.bodyDelta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NoteEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $NoteEntriesTable> {
  $$NoteEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get typeId => $composableBuilder(
    column: $table.typeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyDelta => $composableBuilder(
    column: $table.bodyDelta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NoteEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NoteEntriesTable> {
  $$NoteEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get typeId =>
      $composableBuilder(column: $table.typeId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get bodyDelta =>
      $composableBuilder(column: $table.bodyDelta, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NoteEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NoteEntriesTable,
          NoteEntry,
          $$NoteEntriesTableFilterComposer,
          $$NoteEntriesTableOrderingComposer,
          $$NoteEntriesTableAnnotationComposer,
          $$NoteEntriesTableCreateCompanionBuilder,
          $$NoteEntriesTableUpdateCompanionBuilder,
          (
            NoteEntry,
            BaseReferences<_$AppDatabase, $NoteEntriesTable, NoteEntry>,
          ),
          NoteEntry,
          PrefetchHooks Function()
        > {
  $$NoteEntriesTableTableManager(_$AppDatabase db, $NoteEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NoteEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NoteEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NoteEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> typeId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> bodyDelta = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NoteEntriesCompanion(
                id: id,
                typeId: typeId,
                title: title,
                body: body,
                bodyDelta: bodyDelta,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> typeId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> bodyDelta = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => NoteEntriesCompanion.insert(
                id: id,
                typeId: typeId,
                title: title,
                body: body,
                bodyDelta: bodyDelta,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NoteEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NoteEntriesTable,
      NoteEntry,
      $$NoteEntriesTableFilterComposer,
      $$NoteEntriesTableOrderingComposer,
      $$NoteEntriesTableAnnotationComposer,
      $$NoteEntriesTableCreateCompanionBuilder,
      $$NoteEntriesTableUpdateCompanionBuilder,
      (NoteEntry, BaseReferences<_$AppDatabase, $NoteEntriesTable, NoteEntry>),
      NoteEntry,
      PrefetchHooks Function()
    >;
typedef $$ListEntriesTableCreateCompanionBuilder =
    ListEntriesCompanion Function({
      required String id,
      Value<String> title,
      Value<String> itemsJson,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ListEntriesTableUpdateCompanionBuilder =
    ListEntriesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> itemsJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ListEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ListEntriesTable> {
  $$ListEntriesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemsJson => $composableBuilder(
    column: $table.itemsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ListEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ListEntriesTable> {
  $$ListEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemsJson => $composableBuilder(
    column: $table.itemsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ListEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListEntriesTable> {
  $$ListEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get itemsJson =>
      $composableBuilder(column: $table.itemsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ListEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListEntriesTable,
          ListEntry,
          $$ListEntriesTableFilterComposer,
          $$ListEntriesTableOrderingComposer,
          $$ListEntriesTableAnnotationComposer,
          $$ListEntriesTableCreateCompanionBuilder,
          $$ListEntriesTableUpdateCompanionBuilder,
          (
            ListEntry,
            BaseReferences<_$AppDatabase, $ListEntriesTable, ListEntry>,
          ),
          ListEntry,
          PrefetchHooks Function()
        > {
  $$ListEntriesTableTableManager(_$AppDatabase db, $ListEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> itemsJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ListEntriesCompanion(
                id: id,
                title: title,
                itemsJson: itemsJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> title = const Value.absent(),
                Value<String> itemsJson = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ListEntriesCompanion.insert(
                id: id,
                title: title,
                itemsJson: itemsJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ListEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListEntriesTable,
      ListEntry,
      $$ListEntriesTableFilterComposer,
      $$ListEntriesTableOrderingComposer,
      $$ListEntriesTableAnnotationComposer,
      $$ListEntriesTableCreateCompanionBuilder,
      $$ListEntriesTableUpdateCompanionBuilder,
      (ListEntry, BaseReferences<_$AppDatabase, $ListEntriesTable, ListEntry>),
      ListEntry,
      PrefetchHooks Function()
    >;
typedef $$NotebookEntriesTableCreateCompanionBuilder =
    NotebookEntriesCompanion Function({
      required String id,
      Value<String> title,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$NotebookEntriesTableUpdateCompanionBuilder =
    NotebookEntriesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$NotebookEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $NotebookEntriesTable> {
  $$NotebookEntriesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotebookEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $NotebookEntriesTable> {
  $$NotebookEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotebookEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotebookEntriesTable> {
  $$NotebookEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NotebookEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotebookEntriesTable,
          NotebookEntry,
          $$NotebookEntriesTableFilterComposer,
          $$NotebookEntriesTableOrderingComposer,
          $$NotebookEntriesTableAnnotationComposer,
          $$NotebookEntriesTableCreateCompanionBuilder,
          $$NotebookEntriesTableUpdateCompanionBuilder,
          (
            NotebookEntry,
            BaseReferences<_$AppDatabase, $NotebookEntriesTable, NotebookEntry>,
          ),
          NotebookEntry,
          PrefetchHooks Function()
        > {
  $$NotebookEntriesTableTableManager(
    _$AppDatabase db,
    $NotebookEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotebookEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotebookEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotebookEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotebookEntriesCompanion(
                id: id,
                title: title,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> title = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => NotebookEntriesCompanion.insert(
                id: id,
                title: title,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotebookEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotebookEntriesTable,
      NotebookEntry,
      $$NotebookEntriesTableFilterComposer,
      $$NotebookEntriesTableOrderingComposer,
      $$NotebookEntriesTableAnnotationComposer,
      $$NotebookEntriesTableCreateCompanionBuilder,
      $$NotebookEntriesTableUpdateCompanionBuilder,
      (
        NotebookEntry,
        BaseReferences<_$AppDatabase, $NotebookEntriesTable, NotebookEntry>,
      ),
      NotebookEntry,
      PrefetchHooks Function()
    >;
typedef $$NotebookPagesTableCreateCompanionBuilder =
    NotebookPagesCompanion Function({
      required String id,
      required String notebookId,
      Value<String> title,
      Value<String> body,
      Value<int> position,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$NotebookPagesTableUpdateCompanionBuilder =
    NotebookPagesCompanion Function({
      Value<String> id,
      Value<String> notebookId,
      Value<String> title,
      Value<String> body,
      Value<int> position,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$NotebookPagesTableFilterComposer
    extends Composer<_$AppDatabase, $NotebookPagesTable> {
  $$NotebookPagesTableFilterComposer({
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

  ColumnFilters<String> get notebookId => $composableBuilder(
    column: $table.notebookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotebookPagesTableOrderingComposer
    extends Composer<_$AppDatabase, $NotebookPagesTable> {
  $$NotebookPagesTableOrderingComposer({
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

  ColumnOrderings<String> get notebookId => $composableBuilder(
    column: $table.notebookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotebookPagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotebookPagesTable> {
  $$NotebookPagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get notebookId => $composableBuilder(
    column: $table.notebookId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NotebookPagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotebookPagesTable,
          NotebookPage,
          $$NotebookPagesTableFilterComposer,
          $$NotebookPagesTableOrderingComposer,
          $$NotebookPagesTableAnnotationComposer,
          $$NotebookPagesTableCreateCompanionBuilder,
          $$NotebookPagesTableUpdateCompanionBuilder,
          (
            NotebookPage,
            BaseReferences<_$AppDatabase, $NotebookPagesTable, NotebookPage>,
          ),
          NotebookPage,
          PrefetchHooks Function()
        > {
  $$NotebookPagesTableTableManager(_$AppDatabase db, $NotebookPagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotebookPagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotebookPagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotebookPagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> notebookId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotebookPagesCompanion(
                id: id,
                notebookId: notebookId,
                title: title,
                body: body,
                position: position,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String notebookId,
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int> position = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => NotebookPagesCompanion.insert(
                id: id,
                notebookId: notebookId,
                title: title,
                body: body,
                position: position,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotebookPagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotebookPagesTable,
      NotebookPage,
      $$NotebookPagesTableFilterComposer,
      $$NotebookPagesTableOrderingComposer,
      $$NotebookPagesTableAnnotationComposer,
      $$NotebookPagesTableCreateCompanionBuilder,
      $$NotebookPagesTableUpdateCompanionBuilder,
      (
        NotebookPage,
        BaseReferences<_$AppDatabase, $NotebookPagesTable, NotebookPage>,
      ),
      NotebookPage,
      PrefetchHooks Function()
    >;
typedef $$CodeEntriesTableCreateCompanionBuilder =
    CodeEntriesCompanion Function({
      required String id,
      Value<String> title,
      Value<String> language,
      Value<String> body,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CodeEntriesTableUpdateCompanionBuilder =
    CodeEntriesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> language,
      Value<String> body,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CodeEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $CodeEntriesTable> {
  $$CodeEntriesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CodeEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CodeEntriesTable> {
  $$CodeEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CodeEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CodeEntriesTable> {
  $$CodeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CodeEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CodeEntriesTable,
          CodeEntry,
          $$CodeEntriesTableFilterComposer,
          $$CodeEntriesTableOrderingComposer,
          $$CodeEntriesTableAnnotationComposer,
          $$CodeEntriesTableCreateCompanionBuilder,
          $$CodeEntriesTableUpdateCompanionBuilder,
          (
            CodeEntry,
            BaseReferences<_$AppDatabase, $CodeEntriesTable, CodeEntry>,
          ),
          CodeEntry,
          PrefetchHooks Function()
        > {
  $$CodeEntriesTableTableManager(_$AppDatabase db, $CodeEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CodeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CodeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CodeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CodeEntriesCompanion(
                id: id,
                title: title,
                language: language,
                body: body,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> title = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> body = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CodeEntriesCompanion.insert(
                id: id,
                title: title,
                language: language,
                body: body,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CodeEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CodeEntriesTable,
      CodeEntry,
      $$CodeEntriesTableFilterComposer,
      $$CodeEntriesTableOrderingComposer,
      $$CodeEntriesTableAnnotationComposer,
      $$CodeEntriesTableCreateCompanionBuilder,
      $$CodeEntriesTableUpdateCompanionBuilder,
      (CodeEntry, BaseReferences<_$AppDatabase, $CodeEntriesTable, CodeEntry>),
      CodeEntry,
      PrefetchHooks Function()
    >;
typedef $$SketchEntriesTableCreateCompanionBuilder =
    SketchEntriesCompanion Function({
      required String id,
      Value<String> title,
      Value<String> sketchJson,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SketchEntriesTableUpdateCompanionBuilder =
    SketchEntriesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> sketchJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SketchEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SketchEntriesTable> {
  $$SketchEntriesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sketchJson => $composableBuilder(
    column: $table.sketchJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SketchEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SketchEntriesTable> {
  $$SketchEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sketchJson => $composableBuilder(
    column: $table.sketchJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SketchEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SketchEntriesTable> {
  $$SketchEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get sketchJson => $composableBuilder(
    column: $table.sketchJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SketchEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SketchEntriesTable,
          SketchEntry,
          $$SketchEntriesTableFilterComposer,
          $$SketchEntriesTableOrderingComposer,
          $$SketchEntriesTableAnnotationComposer,
          $$SketchEntriesTableCreateCompanionBuilder,
          $$SketchEntriesTableUpdateCompanionBuilder,
          (
            SketchEntry,
            BaseReferences<_$AppDatabase, $SketchEntriesTable, SketchEntry>,
          ),
          SketchEntry,
          PrefetchHooks Function()
        > {
  $$SketchEntriesTableTableManager(_$AppDatabase db, $SketchEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SketchEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SketchEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SketchEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> sketchJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SketchEntriesCompanion(
                id: id,
                title: title,
                sketchJson: sketchJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> title = const Value.absent(),
                Value<String> sketchJson = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SketchEntriesCompanion.insert(
                id: id,
                title: title,
                sketchJson: sketchJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SketchEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SketchEntriesTable,
      SketchEntry,
      $$SketchEntriesTableFilterComposer,
      $$SketchEntriesTableOrderingComposer,
      $$SketchEntriesTableAnnotationComposer,
      $$SketchEntriesTableCreateCompanionBuilder,
      $$SketchEntriesTableUpdateCompanionBuilder,
      (
        SketchEntry,
        BaseReferences<_$AppDatabase, $SketchEntriesTable, SketchEntry>,
      ),
      SketchEntry,
      PrefetchHooks Function()
    >;
typedef $$VoiceEntriesTableCreateCompanionBuilder =
    VoiceEntriesCompanion Function({
      required String id,
      Value<String> title,
      Value<int> durationMs,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$VoiceEntriesTableUpdateCompanionBuilder =
    VoiceEntriesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<int> durationMs,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$VoiceEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $VoiceEntriesTable> {
  $$VoiceEntriesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VoiceEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $VoiceEntriesTable> {
  $$VoiceEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VoiceEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoiceEntriesTable> {
  $$VoiceEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$VoiceEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoiceEntriesTable,
          VoiceEntry,
          $$VoiceEntriesTableFilterComposer,
          $$VoiceEntriesTableOrderingComposer,
          $$VoiceEntriesTableAnnotationComposer,
          $$VoiceEntriesTableCreateCompanionBuilder,
          $$VoiceEntriesTableUpdateCompanionBuilder,
          (
            VoiceEntry,
            BaseReferences<_$AppDatabase, $VoiceEntriesTable, VoiceEntry>,
          ),
          VoiceEntry,
          PrefetchHooks Function()
        > {
  $$VoiceEntriesTableTableManager(_$AppDatabase db, $VoiceEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoiceEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoiceEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoiceEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoiceEntriesCompanion(
                id: id,
                title: title,
                durationMs: durationMs,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> title = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VoiceEntriesCompanion.insert(
                id: id,
                title: title,
                durationMs: durationMs,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VoiceEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoiceEntriesTable,
      VoiceEntry,
      $$VoiceEntriesTableFilterComposer,
      $$VoiceEntriesTableOrderingComposer,
      $$VoiceEntriesTableAnnotationComposer,
      $$VoiceEntriesTableCreateCompanionBuilder,
      $$VoiceEntriesTableUpdateCompanionBuilder,
      (
        VoiceEntry,
        BaseReferences<_$AppDatabase, $VoiceEntriesTable, VoiceEntry>,
      ),
      VoiceEntry,
      PrefetchHooks Function()
    >;
typedef $$QuickFontColorsTableCreateCompanionBuilder =
    QuickFontColorsCompanion Function({
      Value<int> slot,
      required String colorHex,
    });
typedef $$QuickFontColorsTableUpdateCompanionBuilder =
    QuickFontColorsCompanion Function({
      Value<int> slot,
      Value<String> colorHex,
    });

class $$QuickFontColorsTableFilterComposer
    extends Composer<_$AppDatabase, $QuickFontColorsTable> {
  $$QuickFontColorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuickFontColorsTableOrderingComposer
    extends Composer<_$AppDatabase, $QuickFontColorsTable> {
  $$QuickFontColorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuickFontColorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuickFontColorsTable> {
  $$QuickFontColorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);
}

class $$QuickFontColorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuickFontColorsTable,
          QuickFontColor,
          $$QuickFontColorsTableFilterComposer,
          $$QuickFontColorsTableOrderingComposer,
          $$QuickFontColorsTableAnnotationComposer,
          $$QuickFontColorsTableCreateCompanionBuilder,
          $$QuickFontColorsTableUpdateCompanionBuilder,
          (
            QuickFontColor,
            BaseReferences<
              _$AppDatabase,
              $QuickFontColorsTable,
              QuickFontColor
            >,
          ),
          QuickFontColor,
          PrefetchHooks Function()
        > {
  $$QuickFontColorsTableTableManager(
    _$AppDatabase db,
    $QuickFontColorsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuickFontColorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuickFontColorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuickFontColorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> slot = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
              }) => QuickFontColorsCompanion(slot: slot, colorHex: colorHex),
          createCompanionCallback:
              ({
                Value<int> slot = const Value.absent(),
                required String colorHex,
              }) => QuickFontColorsCompanion.insert(
                slot: slot,
                colorHex: colorHex,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuickFontColorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuickFontColorsTable,
      QuickFontColor,
      $$QuickFontColorsTableFilterComposer,
      $$QuickFontColorsTableOrderingComposer,
      $$QuickFontColorsTableAnnotationComposer,
      $$QuickFontColorsTableCreateCompanionBuilder,
      $$QuickFontColorsTableUpdateCompanionBuilder,
      (
        QuickFontColor,
        BaseReferences<_$AppDatabase, $QuickFontColorsTable, QuickFontColor>,
      ),
      QuickFontColor,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NoteEntriesTableTableManager get noteEntries =>
      $$NoteEntriesTableTableManager(_db, _db.noteEntries);
  $$ListEntriesTableTableManager get listEntries =>
      $$ListEntriesTableTableManager(_db, _db.listEntries);
  $$NotebookEntriesTableTableManager get notebookEntries =>
      $$NotebookEntriesTableTableManager(_db, _db.notebookEntries);
  $$NotebookPagesTableTableManager get notebookPages =>
      $$NotebookPagesTableTableManager(_db, _db.notebookPages);
  $$CodeEntriesTableTableManager get codeEntries =>
      $$CodeEntriesTableTableManager(_db, _db.codeEntries);
  $$SketchEntriesTableTableManager get sketchEntries =>
      $$SketchEntriesTableTableManager(_db, _db.sketchEntries);
  $$VoiceEntriesTableTableManager get voiceEntries =>
      $$VoiceEntriesTableTableManager(_db, _db.voiceEntries);
  $$QuickFontColorsTableTableManager get quickFontColors =>
      $$QuickFontColorsTableTableManager(_db, _db.quickFontColors);
}
