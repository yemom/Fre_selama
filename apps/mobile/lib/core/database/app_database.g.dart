// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LanguagesTable extends Languages
    with TableInfo<$LanguagesTable, Language> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LanguagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _nativeNameMeta = const VerificationMeta(
    'nativeName',
  );
  @override
  late final GeneratedColumn<String> nativeName = GeneratedColumn<String>(
    'native_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scriptTypeMeta = const VerificationMeta(
    'scriptType',
  );
  @override
  late final GeneratedColumn<String> scriptType = GeneratedColumn<String>(
    'script_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ETHIOPIC'),
  );
  static const VerificationMeta _isRtlMeta = const VerificationMeta('isRtl');
  @override
  late final GeneratedColumn<bool> isRtl = GeneratedColumn<bool>(
    'is_rtl',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_rtl" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    nativeName,
    scriptType,
    isRtl,
    displayOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'languages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Language> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('native_name')) {
      context.handle(
        _nativeNameMeta,
        nativeName.isAcceptableOrUnknown(data['native_name']!, _nativeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_nativeNameMeta);
    }
    if (data.containsKey('script_type')) {
      context.handle(
        _scriptTypeMeta,
        scriptType.isAcceptableOrUnknown(data['script_type']!, _scriptTypeMeta),
      );
    }
    if (data.containsKey('is_rtl')) {
      context.handle(
        _isRtlMeta,
        isRtl.isAcceptableOrUnknown(data['is_rtl']!, _isRtlMeta),
      );
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Language map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Language(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nativeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}native_name'],
      )!,
      scriptType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}script_type'],
      )!,
      isRtl: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_rtl'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
    );
  }

  @override
  $LanguagesTable createAlias(String alias) {
    return $LanguagesTable(attachedDatabase, alias);
  }
}

class Language extends DataClass implements Insertable<Language> {
  final String id;
  final String code;
  final String name;
  final String nativeName;
  final String scriptType;
  final bool isRtl;
  final int displayOrder;
  const Language({
    required this.id,
    required this.code,
    required this.name,
    required this.nativeName,
    required this.scriptType,
    required this.isRtl,
    required this.displayOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['native_name'] = Variable<String>(nativeName);
    map['script_type'] = Variable<String>(scriptType);
    map['is_rtl'] = Variable<bool>(isRtl);
    map['display_order'] = Variable<int>(displayOrder);
    return map;
  }

  LanguagesCompanion toCompanion(bool nullToAbsent) {
    return LanguagesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      nativeName: Value(nativeName),
      scriptType: Value(scriptType),
      isRtl: Value(isRtl),
      displayOrder: Value(displayOrder),
    );
  }

  factory Language.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Language(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      nativeName: serializer.fromJson<String>(json['nativeName']),
      scriptType: serializer.fromJson<String>(json['scriptType']),
      isRtl: serializer.fromJson<bool>(json['isRtl']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'nativeName': serializer.toJson<String>(nativeName),
      'scriptType': serializer.toJson<String>(scriptType),
      'isRtl': serializer.toJson<bool>(isRtl),
      'displayOrder': serializer.toJson<int>(displayOrder),
    };
  }

  Language copyWith({
    String? id,
    String? code,
    String? name,
    String? nativeName,
    String? scriptType,
    bool? isRtl,
    int? displayOrder,
  }) => Language(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    nativeName: nativeName ?? this.nativeName,
    scriptType: scriptType ?? this.scriptType,
    isRtl: isRtl ?? this.isRtl,
    displayOrder: displayOrder ?? this.displayOrder,
  );
  Language copyWithCompanion(LanguagesCompanion data) {
    return Language(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      nativeName: data.nativeName.present
          ? data.nativeName.value
          : this.nativeName,
      scriptType: data.scriptType.present
          ? data.scriptType.value
          : this.scriptType,
      isRtl: data.isRtl.present ? data.isRtl.value : this.isRtl,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Language(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('nativeName: $nativeName, ')
          ..write('scriptType: $scriptType, ')
          ..write('isRtl: $isRtl, ')
          ..write('displayOrder: $displayOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, code, name, nativeName, scriptType, isRtl, displayOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Language &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.nativeName == this.nativeName &&
          other.scriptType == this.scriptType &&
          other.isRtl == this.isRtl &&
          other.displayOrder == this.displayOrder);
}

class LanguagesCompanion extends UpdateCompanion<Language> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> nativeName;
  final Value<String> scriptType;
  final Value<bool> isRtl;
  final Value<int> displayOrder;
  final Value<int> rowid;
  const LanguagesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.nativeName = const Value.absent(),
    this.scriptType = const Value.absent(),
    this.isRtl = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LanguagesCompanion.insert({
    required String id,
    required String code,
    required String name,
    required String nativeName,
    this.scriptType = const Value.absent(),
    this.isRtl = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       name = Value(name),
       nativeName = Value(nativeName);
  static Insertable<Language> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? nativeName,
    Expression<String>? scriptType,
    Expression<bool>? isRtl,
    Expression<int>? displayOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (nativeName != null) 'native_name': nativeName,
      if (scriptType != null) 'script_type': scriptType,
      if (isRtl != null) 'is_rtl': isRtl,
      if (displayOrder != null) 'display_order': displayOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LanguagesCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? nativeName,
    Value<String>? scriptType,
    Value<bool>? isRtl,
    Value<int>? displayOrder,
    Value<int>? rowid,
  }) {
    return LanguagesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      nativeName: nativeName ?? this.nativeName,
      scriptType: scriptType ?? this.scriptType,
      isRtl: isRtl ?? this.isRtl,
      displayOrder: displayOrder ?? this.displayOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nativeName.present) {
      map['native_name'] = Variable<String>(nativeName.value);
    }
    if (scriptType.present) {
      map['script_type'] = Variable<String>(scriptType.value);
    }
    if (isRtl.present) {
      map['is_rtl'] = Variable<bool>(isRtl.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LanguagesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('nativeName: $nativeName, ')
          ..write('scriptType: $scriptType, ')
          ..write('isRtl: $isRtl, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _nativeNameMeta = const VerificationMeta(
    'nativeName',
  );
  @override
  late final GeneratedColumn<String> nativeName = GeneratedColumn<String>(
    'native_name',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    name,
    nativeName,
    description,
    parentId,
    displayOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('native_name')) {
      context.handle(
        _nativeNameMeta,
        nativeName.isAcceptableOrUnknown(data['native_name']!, _nativeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_nativeNameMeta);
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
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nativeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}native_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final String id;
  final String slug;
  final String name;
  final String nativeName;
  final String? description;
  final String? parentId;
  final int displayOrder;
  const Category({
    required this.id,
    required this.slug,
    required this.name,
    required this.nativeName,
    this.description,
    this.parentId,
    required this.displayOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['native_name'] = Variable<String>(nativeName);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['display_order'] = Variable<int>(displayOrder);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      slug: Value(slug),
      name: Value(name),
      nativeName: Value(nativeName),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      displayOrder: Value(displayOrder),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      nativeName: serializer.fromJson<String>(json['nativeName']),
      description: serializer.fromJson<String?>(json['description']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'nativeName': serializer.toJson<String>(nativeName),
      'description': serializer.toJson<String?>(description),
      'parentId': serializer.toJson<String?>(parentId),
      'displayOrder': serializer.toJson<int>(displayOrder),
    };
  }

  Category copyWith({
    String? id,
    String? slug,
    String? name,
    String? nativeName,
    Value<String?> description = const Value.absent(),
    Value<String?> parentId = const Value.absent(),
    int? displayOrder,
  }) => Category(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    name: name ?? this.name,
    nativeName: nativeName ?? this.nativeName,
    description: description.present ? description.value : this.description,
    parentId: parentId.present ? parentId.value : this.parentId,
    displayOrder: displayOrder ?? this.displayOrder,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      nativeName: data.nativeName.present
          ? data.nativeName.value
          : this.nativeName,
      description: data.description.present
          ? data.description.value
          : this.description,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('nativeName: $nativeName, ')
          ..write('description: $description, ')
          ..write('parentId: $parentId, ')
          ..write('displayOrder: $displayOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    name,
    nativeName,
    description,
    parentId,
    displayOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.nativeName == this.nativeName &&
          other.description == this.description &&
          other.parentId == this.parentId &&
          other.displayOrder == this.displayOrder);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String> name;
  final Value<String> nativeName;
  final Value<String?> description;
  final Value<String?> parentId;
  final Value<int> displayOrder;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.nativeName = const Value.absent(),
    this.description = const Value.absent(),
    this.parentId = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String slug,
    required String name,
    required String nativeName,
    this.description = const Value.absent(),
    this.parentId = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slug = Value(slug),
       name = Value(name),
       nativeName = Value(nativeName);
  static Insertable<Category> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? nativeName,
    Expression<String>? description,
    Expression<String>? parentId,
    Expression<int>? displayOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (nativeName != null) 'native_name': nativeName,
      if (description != null) 'description': description,
      if (parentId != null) 'parent_id': parentId,
      if (displayOrder != null) 'display_order': displayOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? slug,
    Value<String>? name,
    Value<String>? nativeName,
    Value<String?>? description,
    Value<String?>? parentId,
    Value<int>? displayOrder,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      nativeName: nativeName ?? this.nativeName,
      description: description ?? this.description,
      parentId: parentId ?? this.parentId,
      displayOrder: displayOrder ?? this.displayOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nativeName.present) {
      map['native_name'] = Variable<String>(nativeName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('nativeName: $nativeName, ')
          ..write('description: $description, ')
          ..write('parentId: $parentId, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ArtistsTable extends Artists with TableInfo<$ArtistsTable, Artist> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArtistsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nativeNameMeta = const VerificationMeta(
    'nativeName',
  );
  @override
  late final GeneratedColumn<String> nativeName = GeneratedColumn<String>(
    'native_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biographyMeta = const VerificationMeta(
    'biography',
  );
  @override
  late final GeneratedColumn<String> biography = GeneratedColumn<String>(
    'biography',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, nativeName, biography];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'artists';
  @override
  VerificationContext validateIntegrity(
    Insertable<Artist> instance, {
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
    if (data.containsKey('native_name')) {
      context.handle(
        _nativeNameMeta,
        nativeName.isAcceptableOrUnknown(data['native_name']!, _nativeNameMeta),
      );
    }
    if (data.containsKey('biography')) {
      context.handle(
        _biographyMeta,
        biography.isAcceptableOrUnknown(data['biography']!, _biographyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Artist map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Artist(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nativeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}native_name'],
      ),
      biography: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biography'],
      ),
    );
  }

  @override
  $ArtistsTable createAlias(String alias) {
    return $ArtistsTable(attachedDatabase, alias);
  }
}

class Artist extends DataClass implements Insertable<Artist> {
  final String id;
  final String name;
  final String? nativeName;
  final String? biography;
  const Artist({
    required this.id,
    required this.name,
    this.nativeName,
    this.biography,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || nativeName != null) {
      map['native_name'] = Variable<String>(nativeName);
    }
    if (!nullToAbsent || biography != null) {
      map['biography'] = Variable<String>(biography);
    }
    return map;
  }

  ArtistsCompanion toCompanion(bool nullToAbsent) {
    return ArtistsCompanion(
      id: Value(id),
      name: Value(name),
      nativeName: nativeName == null && nullToAbsent
          ? const Value.absent()
          : Value(nativeName),
      biography: biography == null && nullToAbsent
          ? const Value.absent()
          : Value(biography),
    );
  }

  factory Artist.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Artist(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      nativeName: serializer.fromJson<String?>(json['nativeName']),
      biography: serializer.fromJson<String?>(json['biography']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'nativeName': serializer.toJson<String?>(nativeName),
      'biography': serializer.toJson<String?>(biography),
    };
  }

  Artist copyWith({
    String? id,
    String? name,
    Value<String?> nativeName = const Value.absent(),
    Value<String?> biography = const Value.absent(),
  }) => Artist(
    id: id ?? this.id,
    name: name ?? this.name,
    nativeName: nativeName.present ? nativeName.value : this.nativeName,
    biography: biography.present ? biography.value : this.biography,
  );
  Artist copyWithCompanion(ArtistsCompanion data) {
    return Artist(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      nativeName: data.nativeName.present
          ? data.nativeName.value
          : this.nativeName,
      biography: data.biography.present ? data.biography.value : this.biography,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Artist(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nativeName: $nativeName, ')
          ..write('biography: $biography')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, nativeName, biography);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Artist &&
          other.id == this.id &&
          other.name == this.name &&
          other.nativeName == this.nativeName &&
          other.biography == this.biography);
}

class ArtistsCompanion extends UpdateCompanion<Artist> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> nativeName;
  final Value<String?> biography;
  final Value<int> rowid;
  const ArtistsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.nativeName = const Value.absent(),
    this.biography = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ArtistsCompanion.insert({
    required String id,
    required String name,
    this.nativeName = const Value.absent(),
    this.biography = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<Artist> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? nativeName,
    Expression<String>? biography,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (nativeName != null) 'native_name': nativeName,
      if (biography != null) 'biography': biography,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ArtistsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? nativeName,
    Value<String?>? biography,
    Value<int>? rowid,
  }) {
    return ArtistsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      nativeName: nativeName ?? this.nativeName,
      biography: biography ?? this.biography,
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
    if (nativeName.present) {
      map['native_name'] = Variable<String>(nativeName.value);
    }
    if (biography.present) {
      map['biography'] = Variable<String>(biography.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArtistsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nativeName: $nativeName, ')
          ..write('biography: $biography, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AlbumsTable extends Albums with TableInfo<$AlbumsTable, Album> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlbumsTable(this.attachedDatabase, [this._alias]);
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverImageUrlMeta = const VerificationMeta(
    'coverImageUrl',
  );
  @override
  late final GeneratedColumn<String> coverImageUrl = GeneratedColumn<String>(
    'cover_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _releaseYearMeta = const VerificationMeta(
    'releaseYear',
  );
  @override
  late final GeneratedColumn<int> releaseYear = GeneratedColumn<int>(
    'release_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _artistIdMeta = const VerificationMeta(
    'artistId',
  );
  @override
  late final GeneratedColumn<String> artistId = GeneratedColumn<String>(
    'artist_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _artistNameMeta = const VerificationMeta(
    'artistName',
  );
  @override
  late final GeneratedColumn<String> artistName = GeneratedColumn<String>(
    'artist_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    coverImageUrl,
    releaseYear,
    artistId,
    artistName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'albums';
  @override
  VerificationContext validateIntegrity(
    Insertable<Album> instance, {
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
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('cover_image_url')) {
      context.handle(
        _coverImageUrlMeta,
        coverImageUrl.isAcceptableOrUnknown(
          data['cover_image_url']!,
          _coverImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('release_year')) {
      context.handle(
        _releaseYearMeta,
        releaseYear.isAcceptableOrUnknown(
          data['release_year']!,
          _releaseYearMeta,
        ),
      );
    }
    if (data.containsKey('artist_id')) {
      context.handle(
        _artistIdMeta,
        artistId.isAcceptableOrUnknown(data['artist_id']!, _artistIdMeta),
      );
    }
    if (data.containsKey('artist_name')) {
      context.handle(
        _artistNameMeta,
        artistName.isAcceptableOrUnknown(data['artist_name']!, _artistNameMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Album map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Album(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      coverImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_image_url'],
      ),
      releaseYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}release_year'],
      ),
      artistId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist_id'],
      ),
      artistName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist_name'],
      ),
    );
  }

  @override
  $AlbumsTable createAlias(String alias) {
    return $AlbumsTable(attachedDatabase, alias);
  }
}

class Album extends DataClass implements Insertable<Album> {
  final String id;
  final String title;
  final String? description;
  final String? coverImageUrl;
  final int? releaseYear;
  final String? artistId;
  final String? artistName;
  const Album({
    required this.id,
    required this.title,
    this.description,
    this.coverImageUrl,
    this.releaseYear,
    this.artistId,
    this.artistName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || coverImageUrl != null) {
      map['cover_image_url'] = Variable<String>(coverImageUrl);
    }
    if (!nullToAbsent || releaseYear != null) {
      map['release_year'] = Variable<int>(releaseYear);
    }
    if (!nullToAbsent || artistId != null) {
      map['artist_id'] = Variable<String>(artistId);
    }
    if (!nullToAbsent || artistName != null) {
      map['artist_name'] = Variable<String>(artistName);
    }
    return map;
  }

  AlbumsCompanion toCompanion(bool nullToAbsent) {
    return AlbumsCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      coverImageUrl: coverImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(coverImageUrl),
      releaseYear: releaseYear == null && nullToAbsent
          ? const Value.absent()
          : Value(releaseYear),
      artistId: artistId == null && nullToAbsent
          ? const Value.absent()
          : Value(artistId),
      artistName: artistName == null && nullToAbsent
          ? const Value.absent()
          : Value(artistName),
    );
  }

  factory Album.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Album(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      coverImageUrl: serializer.fromJson<String?>(json['coverImageUrl']),
      releaseYear: serializer.fromJson<int?>(json['releaseYear']),
      artistId: serializer.fromJson<String?>(json['artistId']),
      artistName: serializer.fromJson<String?>(json['artistName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'coverImageUrl': serializer.toJson<String?>(coverImageUrl),
      'releaseYear': serializer.toJson<int?>(releaseYear),
      'artistId': serializer.toJson<String?>(artistId),
      'artistName': serializer.toJson<String?>(artistName),
    };
  }

  Album copyWith({
    String? id,
    String? title,
    Value<String?> description = const Value.absent(),
    Value<String?> coverImageUrl = const Value.absent(),
    Value<int?> releaseYear = const Value.absent(),
    Value<String?> artistId = const Value.absent(),
    Value<String?> artistName = const Value.absent(),
  }) => Album(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    coverImageUrl: coverImageUrl.present
        ? coverImageUrl.value
        : this.coverImageUrl,
    releaseYear: releaseYear.present ? releaseYear.value : this.releaseYear,
    artistId: artistId.present ? artistId.value : this.artistId,
    artistName: artistName.present ? artistName.value : this.artistName,
  );
  Album copyWithCompanion(AlbumsCompanion data) {
    return Album(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      coverImageUrl: data.coverImageUrl.present
          ? data.coverImageUrl.value
          : this.coverImageUrl,
      releaseYear: data.releaseYear.present
          ? data.releaseYear.value
          : this.releaseYear,
      artistId: data.artistId.present ? data.artistId.value : this.artistId,
      artistName: data.artistName.present
          ? data.artistName.value
          : this.artistName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Album(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('coverImageUrl: $coverImageUrl, ')
          ..write('releaseYear: $releaseYear, ')
          ..write('artistId: $artistId, ')
          ..write('artistName: $artistName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    coverImageUrl,
    releaseYear,
    artistId,
    artistName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Album &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.coverImageUrl == this.coverImageUrl &&
          other.releaseYear == this.releaseYear &&
          other.artistId == this.artistId &&
          other.artistName == this.artistName);
}

class AlbumsCompanion extends UpdateCompanion<Album> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<String?> coverImageUrl;
  final Value<int?> releaseYear;
  final Value<String?> artistId;
  final Value<String?> artistName;
  final Value<int> rowid;
  const AlbumsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.coverImageUrl = const Value.absent(),
    this.releaseYear = const Value.absent(),
    this.artistId = const Value.absent(),
    this.artistName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlbumsCompanion.insert({
    required String id,
    required String title,
    this.description = const Value.absent(),
    this.coverImageUrl = const Value.absent(),
    this.releaseYear = const Value.absent(),
    this.artistId = const Value.absent(),
    this.artistName = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title);
  static Insertable<Album> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? coverImageUrl,
    Expression<int>? releaseYear,
    Expression<String>? artistId,
    Expression<String>? artistName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (coverImageUrl != null) 'cover_image_url': coverImageUrl,
      if (releaseYear != null) 'release_year': releaseYear,
      if (artistId != null) 'artist_id': artistId,
      if (artistName != null) 'artist_name': artistName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlbumsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? description,
    Value<String?>? coverImageUrl,
    Value<int?>? releaseYear,
    Value<String?>? artistId,
    Value<String?>? artistName,
    Value<int>? rowid,
  }) {
    return AlbumsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      releaseYear: releaseYear ?? this.releaseYear,
      artistId: artistId ?? this.artistId,
      artistName: artistName ?? this.artistName,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (coverImageUrl.present) {
      map['cover_image_url'] = Variable<String>(coverImageUrl.value);
    }
    if (releaseYear.present) {
      map['release_year'] = Variable<int>(releaseYear.value);
    }
    if (artistId.present) {
      map['artist_id'] = Variable<String>(artistId.value);
    }
    if (artistName.present) {
      map['artist_name'] = Variable<String>(artistName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlbumsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('coverImageUrl: $coverImageUrl, ')
          ..write('releaseYear: $releaseYear, ')
          ..write('artistId: $artistId, ')
          ..write('artistName: $artistName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MezmursTable extends Mezmurs with TableInfo<$MezmursTable, Mezmur> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MezmursTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _primaryTitleMeta = const VerificationMeta(
    'primaryTitle',
  );
  @override
  late final GeneratedColumn<String> primaryTitle = GeneratedColumn<String>(
    'primary_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alternativeTitleMeta = const VerificationMeta(
    'alternativeTitle',
  );
  @override
  late final GeneratedColumn<String> alternativeTitle = GeneratedColumn<String>(
    'alternative_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _albumIdMeta = const VerificationMeta(
    'albumId',
  );
  @override
  late final GeneratedColumn<String> albumId = GeneratedColumn<String>(
    'album_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentVersionMeta = const VerificationMeta(
    'currentVersion',
  );
  @override
  late final GeneratedColumn<int> currentVersion = GeneratedColumn<int>(
    'current_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceAttributionMeta = const VerificationMeta(
    'sourceAttribution',
  );
  @override
  late final GeneratedColumn<String> sourceAttribution =
      GeneratedColumn<String>(
        'source_attribution',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _copyrightNoteMeta = const VerificationMeta(
    'copyrightNote',
  );
  @override
  late final GeneratedColumn<String> copyrightNote = GeneratedColumn<String>(
    'copyright_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _canCopyShareMeta = const VerificationMeta(
    'canCopyShare',
  );
  @override
  late final GeneratedColumn<bool> canCopyShare = GeneratedColumn<bool>(
    'can_copy_share',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("can_copy_share" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isFeaturedMeta = const VerificationMeta(
    'isFeatured',
  );
  @override
  late final GeneratedColumn<bool> isFeatured = GeneratedColumn<bool>(
    'is_featured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_featured" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    slug,
    primaryTitle,
    alternativeTitle,
    description,
    categoryId,
    albumId,
    currentVersion,
    revisionId,
    sourceAttribution,
    copyrightNote,
    canCopyShare,
    isFeatured,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mezmurs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Mezmur> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('primary_title')) {
      context.handle(
        _primaryTitleMeta,
        primaryTitle.isAcceptableOrUnknown(
          data['primary_title']!,
          _primaryTitleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_primaryTitleMeta);
    }
    if (data.containsKey('alternative_title')) {
      context.handle(
        _alternativeTitleMeta,
        alternativeTitle.isAcceptableOrUnknown(
          data['alternative_title']!,
          _alternativeTitleMeta,
        ),
      );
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
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('album_id')) {
      context.handle(
        _albumIdMeta,
        albumId.isAcceptableOrUnknown(data['album_id']!, _albumIdMeta),
      );
    }
    if (data.containsKey('current_version')) {
      context.handle(
        _currentVersionMeta,
        currentVersion.isAcceptableOrUnknown(
          data['current_version']!,
          _currentVersionMeta,
        ),
      );
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    }
    if (data.containsKey('source_attribution')) {
      context.handle(
        _sourceAttributionMeta,
        sourceAttribution.isAcceptableOrUnknown(
          data['source_attribution']!,
          _sourceAttributionMeta,
        ),
      );
    }
    if (data.containsKey('copyright_note')) {
      context.handle(
        _copyrightNoteMeta,
        copyrightNote.isAcceptableOrUnknown(
          data['copyright_note']!,
          _copyrightNoteMeta,
        ),
      );
    }
    if (data.containsKey('can_copy_share')) {
      context.handle(
        _canCopyShareMeta,
        canCopyShare.isAcceptableOrUnknown(
          data['can_copy_share']!,
          _canCopyShareMeta,
        ),
      );
    }
    if (data.containsKey('is_featured')) {
      context.handle(
        _isFeaturedMeta,
        isFeatured.isAcceptableOrUnknown(data['is_featured']!, _isFeaturedMeta),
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
  Mezmur map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Mezmur(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      primaryTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_title'],
      )!,
      alternativeTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alternative_title'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      albumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}album_id'],
      ),
      currentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_version'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      ),
      sourceAttribution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_attribution'],
      ),
      copyrightNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copyright_note'],
      ),
      canCopyShare: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}can_copy_share'],
      )!,
      isFeatured: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_featured'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MezmursTable createAlias(String alias) {
    return $MezmursTable(attachedDatabase, alias);
  }
}

class Mezmur extends DataClass implements Insertable<Mezmur> {
  final String id;
  final String slug;
  final String primaryTitle;
  final String? alternativeTitle;
  final String? description;
  final String? categoryId;
  final String? albumId;
  final int currentVersion;
  final String? revisionId;
  final String? sourceAttribution;
  final String? copyrightNote;
  final bool canCopyShare;
  final bool isFeatured;
  final DateTime updatedAt;
  const Mezmur({
    required this.id,
    required this.slug,
    required this.primaryTitle,
    this.alternativeTitle,
    this.description,
    this.categoryId,
    this.albumId,
    required this.currentVersion,
    this.revisionId,
    this.sourceAttribution,
    this.copyrightNote,
    required this.canCopyShare,
    required this.isFeatured,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    map['primary_title'] = Variable<String>(primaryTitle);
    if (!nullToAbsent || alternativeTitle != null) {
      map['alternative_title'] = Variable<String>(alternativeTitle);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    if (!nullToAbsent || albumId != null) {
      map['album_id'] = Variable<String>(albumId);
    }
    map['current_version'] = Variable<int>(currentVersion);
    if (!nullToAbsent || revisionId != null) {
      map['revision_id'] = Variable<String>(revisionId);
    }
    if (!nullToAbsent || sourceAttribution != null) {
      map['source_attribution'] = Variable<String>(sourceAttribution);
    }
    if (!nullToAbsent || copyrightNote != null) {
      map['copyright_note'] = Variable<String>(copyrightNote);
    }
    map['can_copy_share'] = Variable<bool>(canCopyShare);
    map['is_featured'] = Variable<bool>(isFeatured);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MezmursCompanion toCompanion(bool nullToAbsent) {
    return MezmursCompanion(
      id: Value(id),
      slug: Value(slug),
      primaryTitle: Value(primaryTitle),
      alternativeTitle: alternativeTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(alternativeTitle),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      albumId: albumId == null && nullToAbsent
          ? const Value.absent()
          : Value(albumId),
      currentVersion: Value(currentVersion),
      revisionId: revisionId == null && nullToAbsent
          ? const Value.absent()
          : Value(revisionId),
      sourceAttribution: sourceAttribution == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceAttribution),
      copyrightNote: copyrightNote == null && nullToAbsent
          ? const Value.absent()
          : Value(copyrightNote),
      canCopyShare: Value(canCopyShare),
      isFeatured: Value(isFeatured),
      updatedAt: Value(updatedAt),
    );
  }

  factory Mezmur.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Mezmur(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      primaryTitle: serializer.fromJson<String>(json['primaryTitle']),
      alternativeTitle: serializer.fromJson<String?>(json['alternativeTitle']),
      description: serializer.fromJson<String?>(json['description']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      albumId: serializer.fromJson<String?>(json['albumId']),
      currentVersion: serializer.fromJson<int>(json['currentVersion']),
      revisionId: serializer.fromJson<String?>(json['revisionId']),
      sourceAttribution: serializer.fromJson<String?>(
        json['sourceAttribution'],
      ),
      copyrightNote: serializer.fromJson<String?>(json['copyrightNote']),
      canCopyShare: serializer.fromJson<bool>(json['canCopyShare']),
      isFeatured: serializer.fromJson<bool>(json['isFeatured']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'primaryTitle': serializer.toJson<String>(primaryTitle),
      'alternativeTitle': serializer.toJson<String?>(alternativeTitle),
      'description': serializer.toJson<String?>(description),
      'categoryId': serializer.toJson<String?>(categoryId),
      'albumId': serializer.toJson<String?>(albumId),
      'currentVersion': serializer.toJson<int>(currentVersion),
      'revisionId': serializer.toJson<String?>(revisionId),
      'sourceAttribution': serializer.toJson<String?>(sourceAttribution),
      'copyrightNote': serializer.toJson<String?>(copyrightNote),
      'canCopyShare': serializer.toJson<bool>(canCopyShare),
      'isFeatured': serializer.toJson<bool>(isFeatured),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Mezmur copyWith({
    String? id,
    String? slug,
    String? primaryTitle,
    Value<String?> alternativeTitle = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> categoryId = const Value.absent(),
    Value<String?> albumId = const Value.absent(),
    int? currentVersion,
    Value<String?> revisionId = const Value.absent(),
    Value<String?> sourceAttribution = const Value.absent(),
    Value<String?> copyrightNote = const Value.absent(),
    bool? canCopyShare,
    bool? isFeatured,
    DateTime? updatedAt,
  }) => Mezmur(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    primaryTitle: primaryTitle ?? this.primaryTitle,
    alternativeTitle: alternativeTitle.present
        ? alternativeTitle.value
        : this.alternativeTitle,
    description: description.present ? description.value : this.description,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    albumId: albumId.present ? albumId.value : this.albumId,
    currentVersion: currentVersion ?? this.currentVersion,
    revisionId: revisionId.present ? revisionId.value : this.revisionId,
    sourceAttribution: sourceAttribution.present
        ? sourceAttribution.value
        : this.sourceAttribution,
    copyrightNote: copyrightNote.present
        ? copyrightNote.value
        : this.copyrightNote,
    canCopyShare: canCopyShare ?? this.canCopyShare,
    isFeatured: isFeatured ?? this.isFeatured,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Mezmur copyWithCompanion(MezmursCompanion data) {
    return Mezmur(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      primaryTitle: data.primaryTitle.present
          ? data.primaryTitle.value
          : this.primaryTitle,
      alternativeTitle: data.alternativeTitle.present
          ? data.alternativeTitle.value
          : this.alternativeTitle,
      description: data.description.present
          ? data.description.value
          : this.description,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      albumId: data.albumId.present ? data.albumId.value : this.albumId,
      currentVersion: data.currentVersion.present
          ? data.currentVersion.value
          : this.currentVersion,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      sourceAttribution: data.sourceAttribution.present
          ? data.sourceAttribution.value
          : this.sourceAttribution,
      copyrightNote: data.copyrightNote.present
          ? data.copyrightNote.value
          : this.copyrightNote,
      canCopyShare: data.canCopyShare.present
          ? data.canCopyShare.value
          : this.canCopyShare,
      isFeatured: data.isFeatured.present
          ? data.isFeatured.value
          : this.isFeatured,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Mezmur(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('primaryTitle: $primaryTitle, ')
          ..write('alternativeTitle: $alternativeTitle, ')
          ..write('description: $description, ')
          ..write('categoryId: $categoryId, ')
          ..write('albumId: $albumId, ')
          ..write('currentVersion: $currentVersion, ')
          ..write('revisionId: $revisionId, ')
          ..write('sourceAttribution: $sourceAttribution, ')
          ..write('copyrightNote: $copyrightNote, ')
          ..write('canCopyShare: $canCopyShare, ')
          ..write('isFeatured: $isFeatured, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    primaryTitle,
    alternativeTitle,
    description,
    categoryId,
    albumId,
    currentVersion,
    revisionId,
    sourceAttribution,
    copyrightNote,
    canCopyShare,
    isFeatured,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Mezmur &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.primaryTitle == this.primaryTitle &&
          other.alternativeTitle == this.alternativeTitle &&
          other.description == this.description &&
          other.categoryId == this.categoryId &&
          other.albumId == this.albumId &&
          other.currentVersion == this.currentVersion &&
          other.revisionId == this.revisionId &&
          other.sourceAttribution == this.sourceAttribution &&
          other.copyrightNote == this.copyrightNote &&
          other.canCopyShare == this.canCopyShare &&
          other.isFeatured == this.isFeatured &&
          other.updatedAt == this.updatedAt);
}

class MezmursCompanion extends UpdateCompanion<Mezmur> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String> primaryTitle;
  final Value<String?> alternativeTitle;
  final Value<String?> description;
  final Value<String?> categoryId;
  final Value<String?> albumId;
  final Value<int> currentVersion;
  final Value<String?> revisionId;
  final Value<String?> sourceAttribution;
  final Value<String?> copyrightNote;
  final Value<bool> canCopyShare;
  final Value<bool> isFeatured;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MezmursCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.primaryTitle = const Value.absent(),
    this.alternativeTitle = const Value.absent(),
    this.description = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.albumId = const Value.absent(),
    this.currentVersion = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.sourceAttribution = const Value.absent(),
    this.copyrightNote = const Value.absent(),
    this.canCopyShare = const Value.absent(),
    this.isFeatured = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MezmursCompanion.insert({
    required String id,
    required String slug,
    required String primaryTitle,
    this.alternativeTitle = const Value.absent(),
    this.description = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.albumId = const Value.absent(),
    this.currentVersion = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.sourceAttribution = const Value.absent(),
    this.copyrightNote = const Value.absent(),
    this.canCopyShare = const Value.absent(),
    this.isFeatured = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slug = Value(slug),
       primaryTitle = Value(primaryTitle),
       updatedAt = Value(updatedAt);
  static Insertable<Mezmur> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? primaryTitle,
    Expression<String>? alternativeTitle,
    Expression<String>? description,
    Expression<String>? categoryId,
    Expression<String>? albumId,
    Expression<int>? currentVersion,
    Expression<String>? revisionId,
    Expression<String>? sourceAttribution,
    Expression<String>? copyrightNote,
    Expression<bool>? canCopyShare,
    Expression<bool>? isFeatured,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (primaryTitle != null) 'primary_title': primaryTitle,
      if (alternativeTitle != null) 'alternative_title': alternativeTitle,
      if (description != null) 'description': description,
      if (categoryId != null) 'category_id': categoryId,
      if (albumId != null) 'album_id': albumId,
      if (currentVersion != null) 'current_version': currentVersion,
      if (revisionId != null) 'revision_id': revisionId,
      if (sourceAttribution != null) 'source_attribution': sourceAttribution,
      if (copyrightNote != null) 'copyright_note': copyrightNote,
      if (canCopyShare != null) 'can_copy_share': canCopyShare,
      if (isFeatured != null) 'is_featured': isFeatured,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MezmursCompanion copyWith({
    Value<String>? id,
    Value<String>? slug,
    Value<String>? primaryTitle,
    Value<String?>? alternativeTitle,
    Value<String?>? description,
    Value<String?>? categoryId,
    Value<String?>? albumId,
    Value<int>? currentVersion,
    Value<String?>? revisionId,
    Value<String?>? sourceAttribution,
    Value<String?>? copyrightNote,
    Value<bool>? canCopyShare,
    Value<bool>? isFeatured,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MezmursCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      primaryTitle: primaryTitle ?? this.primaryTitle,
      alternativeTitle: alternativeTitle ?? this.alternativeTitle,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      albumId: albumId ?? this.albumId,
      currentVersion: currentVersion ?? this.currentVersion,
      revisionId: revisionId ?? this.revisionId,
      sourceAttribution: sourceAttribution ?? this.sourceAttribution,
      copyrightNote: copyrightNote ?? this.copyrightNote,
      canCopyShare: canCopyShare ?? this.canCopyShare,
      isFeatured: isFeatured ?? this.isFeatured,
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
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (primaryTitle.present) {
      map['primary_title'] = Variable<String>(primaryTitle.value);
    }
    if (alternativeTitle.present) {
      map['alternative_title'] = Variable<String>(alternativeTitle.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (albumId.present) {
      map['album_id'] = Variable<String>(albumId.value);
    }
    if (currentVersion.present) {
      map['current_version'] = Variable<int>(currentVersion.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (sourceAttribution.present) {
      map['source_attribution'] = Variable<String>(sourceAttribution.value);
    }
    if (copyrightNote.present) {
      map['copyright_note'] = Variable<String>(copyrightNote.value);
    }
    if (canCopyShare.present) {
      map['can_copy_share'] = Variable<bool>(canCopyShare.value);
    }
    if (isFeatured.present) {
      map['is_featured'] = Variable<bool>(isFeatured.value);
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
    return (StringBuffer('MezmursCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('primaryTitle: $primaryTitle, ')
          ..write('alternativeTitle: $alternativeTitle, ')
          ..write('description: $description, ')
          ..write('categoryId: $categoryId, ')
          ..write('albumId: $albumId, ')
          ..write('currentVersion: $currentVersion, ')
          ..write('revisionId: $revisionId, ')
          ..write('sourceAttribution: $sourceAttribution, ')
          ..write('copyrightNote: $copyrightNote, ')
          ..write('canCopyShare: $canCopyShare, ')
          ..write('isFeatured: $isFeatured, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MezmurArtistsTable extends MezmurArtists
    with TableInfo<$MezmurArtistsTable, MezmurArtist> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MezmurArtistsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mezmurIdMeta = const VerificationMeta(
    'mezmurId',
  );
  @override
  late final GeneratedColumn<String> mezmurId = GeneratedColumn<String>(
    'mezmur_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mezmurs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _artistIdMeta = const VerificationMeta(
    'artistId',
  );
  @override
  late final GeneratedColumn<String> artistId = GeneratedColumn<String>(
    'artist_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artistNameMeta = const VerificationMeta(
    'artistName',
  );
  @override
  late final GeneratedColumn<String> artistName = GeneratedColumn<String>(
    'artist_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artistNativeNameMeta = const VerificationMeta(
    'artistNativeName',
  );
  @override
  late final GeneratedColumn<String> artistNativeName = GeneratedColumn<String>(
    'artist_native_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleLabelMeta = const VerificationMeta(
    'roleLabel',
  );
  @override
  late final GeneratedColumn<String> roleLabel = GeneratedColumn<String>(
    'role_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ZEMARI'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    mezmurId,
    artistId,
    artistName,
    artistNativeName,
    roleLabel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mezmur_artists';
  @override
  VerificationContext validateIntegrity(
    Insertable<MezmurArtist> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mezmur_id')) {
      context.handle(
        _mezmurIdMeta,
        mezmurId.isAcceptableOrUnknown(data['mezmur_id']!, _mezmurIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mezmurIdMeta);
    }
    if (data.containsKey('artist_id')) {
      context.handle(
        _artistIdMeta,
        artistId.isAcceptableOrUnknown(data['artist_id']!, _artistIdMeta),
      );
    } else if (isInserting) {
      context.missing(_artistIdMeta);
    }
    if (data.containsKey('artist_name')) {
      context.handle(
        _artistNameMeta,
        artistName.isAcceptableOrUnknown(data['artist_name']!, _artistNameMeta),
      );
    } else if (isInserting) {
      context.missing(_artistNameMeta);
    }
    if (data.containsKey('artist_native_name')) {
      context.handle(
        _artistNativeNameMeta,
        artistNativeName.isAcceptableOrUnknown(
          data['artist_native_name']!,
          _artistNativeNameMeta,
        ),
      );
    }
    if (data.containsKey('role_label')) {
      context.handle(
        _roleLabelMeta,
        roleLabel.isAcceptableOrUnknown(data['role_label']!, _roleLabelMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mezmurId, artistId};
  @override
  MezmurArtist map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MezmurArtist(
      mezmurId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mezmur_id'],
      )!,
      artistId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist_id'],
      )!,
      artistName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist_name'],
      )!,
      artistNativeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist_native_name'],
      ),
      roleLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role_label'],
      )!,
    );
  }

  @override
  $MezmurArtistsTable createAlias(String alias) {
    return $MezmurArtistsTable(attachedDatabase, alias);
  }
}

class MezmurArtist extends DataClass implements Insertable<MezmurArtist> {
  final String mezmurId;
  final String artistId;
  final String artistName;
  final String? artistNativeName;
  final String roleLabel;
  const MezmurArtist({
    required this.mezmurId,
    required this.artistId,
    required this.artistName,
    this.artistNativeName,
    required this.roleLabel,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mezmur_id'] = Variable<String>(mezmurId);
    map['artist_id'] = Variable<String>(artistId);
    map['artist_name'] = Variable<String>(artistName);
    if (!nullToAbsent || artistNativeName != null) {
      map['artist_native_name'] = Variable<String>(artistNativeName);
    }
    map['role_label'] = Variable<String>(roleLabel);
    return map;
  }

  MezmurArtistsCompanion toCompanion(bool nullToAbsent) {
    return MezmurArtistsCompanion(
      mezmurId: Value(mezmurId),
      artistId: Value(artistId),
      artistName: Value(artistName),
      artistNativeName: artistNativeName == null && nullToAbsent
          ? const Value.absent()
          : Value(artistNativeName),
      roleLabel: Value(roleLabel),
    );
  }

  factory MezmurArtist.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MezmurArtist(
      mezmurId: serializer.fromJson<String>(json['mezmurId']),
      artistId: serializer.fromJson<String>(json['artistId']),
      artistName: serializer.fromJson<String>(json['artistName']),
      artistNativeName: serializer.fromJson<String?>(json['artistNativeName']),
      roleLabel: serializer.fromJson<String>(json['roleLabel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mezmurId': serializer.toJson<String>(mezmurId),
      'artistId': serializer.toJson<String>(artistId),
      'artistName': serializer.toJson<String>(artistName),
      'artistNativeName': serializer.toJson<String?>(artistNativeName),
      'roleLabel': serializer.toJson<String>(roleLabel),
    };
  }

  MezmurArtist copyWith({
    String? mezmurId,
    String? artistId,
    String? artistName,
    Value<String?> artistNativeName = const Value.absent(),
    String? roleLabel,
  }) => MezmurArtist(
    mezmurId: mezmurId ?? this.mezmurId,
    artistId: artistId ?? this.artistId,
    artistName: artistName ?? this.artistName,
    artistNativeName: artistNativeName.present
        ? artistNativeName.value
        : this.artistNativeName,
    roleLabel: roleLabel ?? this.roleLabel,
  );
  MezmurArtist copyWithCompanion(MezmurArtistsCompanion data) {
    return MezmurArtist(
      mezmurId: data.mezmurId.present ? data.mezmurId.value : this.mezmurId,
      artistId: data.artistId.present ? data.artistId.value : this.artistId,
      artistName: data.artistName.present
          ? data.artistName.value
          : this.artistName,
      artistNativeName: data.artistNativeName.present
          ? data.artistNativeName.value
          : this.artistNativeName,
      roleLabel: data.roleLabel.present ? data.roleLabel.value : this.roleLabel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MezmurArtist(')
          ..write('mezmurId: $mezmurId, ')
          ..write('artistId: $artistId, ')
          ..write('artistName: $artistName, ')
          ..write('artistNativeName: $artistNativeName, ')
          ..write('roleLabel: $roleLabel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(mezmurId, artistId, artistName, artistNativeName, roleLabel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MezmurArtist &&
          other.mezmurId == this.mezmurId &&
          other.artistId == this.artistId &&
          other.artistName == this.artistName &&
          other.artistNativeName == this.artistNativeName &&
          other.roleLabel == this.roleLabel);
}

class MezmurArtistsCompanion extends UpdateCompanion<MezmurArtist> {
  final Value<String> mezmurId;
  final Value<String> artistId;
  final Value<String> artistName;
  final Value<String?> artistNativeName;
  final Value<String> roleLabel;
  final Value<int> rowid;
  const MezmurArtistsCompanion({
    this.mezmurId = const Value.absent(),
    this.artistId = const Value.absent(),
    this.artistName = const Value.absent(),
    this.artistNativeName = const Value.absent(),
    this.roleLabel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MezmurArtistsCompanion.insert({
    required String mezmurId,
    required String artistId,
    required String artistName,
    this.artistNativeName = const Value.absent(),
    this.roleLabel = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : mezmurId = Value(mezmurId),
       artistId = Value(artistId),
       artistName = Value(artistName);
  static Insertable<MezmurArtist> custom({
    Expression<String>? mezmurId,
    Expression<String>? artistId,
    Expression<String>? artistName,
    Expression<String>? artistNativeName,
    Expression<String>? roleLabel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mezmurId != null) 'mezmur_id': mezmurId,
      if (artistId != null) 'artist_id': artistId,
      if (artistName != null) 'artist_name': artistName,
      if (artistNativeName != null) 'artist_native_name': artistNativeName,
      if (roleLabel != null) 'role_label': roleLabel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MezmurArtistsCompanion copyWith({
    Value<String>? mezmurId,
    Value<String>? artistId,
    Value<String>? artistName,
    Value<String?>? artistNativeName,
    Value<String>? roleLabel,
    Value<int>? rowid,
  }) {
    return MezmurArtistsCompanion(
      mezmurId: mezmurId ?? this.mezmurId,
      artistId: artistId ?? this.artistId,
      artistName: artistName ?? this.artistName,
      artistNativeName: artistNativeName ?? this.artistNativeName,
      roleLabel: roleLabel ?? this.roleLabel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mezmurId.present) {
      map['mezmur_id'] = Variable<String>(mezmurId.value);
    }
    if (artistId.present) {
      map['artist_id'] = Variable<String>(artistId.value);
    }
    if (artistName.present) {
      map['artist_name'] = Variable<String>(artistName.value);
    }
    if (artistNativeName.present) {
      map['artist_native_name'] = Variable<String>(artistNativeName.value);
    }
    if (roleLabel.present) {
      map['role_label'] = Variable<String>(roleLabel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MezmurArtistsCompanion(')
          ..write('mezmurId: $mezmurId, ')
          ..write('artistId: $artistId, ')
          ..write('artistName: $artistName, ')
          ..write('artistNativeName: $artistNativeName, ')
          ..write('roleLabel: $roleLabel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MezmurRenditionsTable extends MezmurRenditions
    with TableInfo<$MezmurRenditionsTable, MezmurRendition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MezmurRenditionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mezmurIdMeta = const VerificationMeta(
    'mezmurId',
  );
  @override
  late final GeneratedColumn<String> mezmurId = GeneratedColumn<String>(
    'mezmur_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mezmurs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageNameMeta = const VerificationMeta(
    'languageName',
  );
  @override
  late final GeneratedColumn<String> languageName = GeneratedColumn<String>(
    'language_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageNativeNameMeta =
      const VerificationMeta('languageNativeName');
  @override
  late final GeneratedColumn<String> languageNativeName =
      GeneratedColumn<String>(
        'language_native_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _renditionTypeMeta = const VerificationMeta(
    'renditionType',
  );
  @override
  late final GeneratedColumn<String> renditionType = GeneratedColumn<String>(
    'rendition_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ORIGINAL'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtitleMeta = const VerificationMeta(
    'subtitle',
  );
  @override
  late final GeneratedColumn<String> subtitle = GeneratedColumn<String>(
    'subtitle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _publicationVersionMeta =
      const VerificationMeta('publicationVersion');
  @override
  late final GeneratedColumn<int> publicationVersion = GeneratedColumn<int>(
    'publication_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isVerifiedMeta = const VerificationMeta(
    'isVerified',
  );
  @override
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
    'is_verified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_verified" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mezmurId,
    languageCode,
    languageName,
    languageNativeName,
    renditionType,
    title,
    subtitle,
    publicationVersion,
    isVerified,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mezmur_renditions';
  @override
  VerificationContext validateIntegrity(
    Insertable<MezmurRendition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mezmur_id')) {
      context.handle(
        _mezmurIdMeta,
        mezmurId.isAcceptableOrUnknown(data['mezmur_id']!, _mezmurIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mezmurIdMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_languageCodeMeta);
    }
    if (data.containsKey('language_name')) {
      context.handle(
        _languageNameMeta,
        languageName.isAcceptableOrUnknown(
          data['language_name']!,
          _languageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_languageNameMeta);
    }
    if (data.containsKey('language_native_name')) {
      context.handle(
        _languageNativeNameMeta,
        languageNativeName.isAcceptableOrUnknown(
          data['language_native_name']!,
          _languageNativeNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_languageNativeNameMeta);
    }
    if (data.containsKey('rendition_type')) {
      context.handle(
        _renditionTypeMeta,
        renditionType.isAcceptableOrUnknown(
          data['rendition_type']!,
          _renditionTypeMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('subtitle')) {
      context.handle(
        _subtitleMeta,
        subtitle.isAcceptableOrUnknown(data['subtitle']!, _subtitleMeta),
      );
    }
    if (data.containsKey('publication_version')) {
      context.handle(
        _publicationVersionMeta,
        publicationVersion.isAcceptableOrUnknown(
          data['publication_version']!,
          _publicationVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_verified')) {
      context.handle(
        _isVerifiedMeta,
        isVerified.isAcceptableOrUnknown(data['is_verified']!, _isVerifiedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MezmurRendition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MezmurRendition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mezmurId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mezmur_id'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      languageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_name'],
      )!,
      languageNativeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_native_name'],
      )!,
      renditionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rendition_type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      subtitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle'],
      ),
      publicationVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}publication_version'],
      )!,
      isVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_verified'],
      )!,
    );
  }

  @override
  $MezmurRenditionsTable createAlias(String alias) {
    return $MezmurRenditionsTable(attachedDatabase, alias);
  }
}

class MezmurRendition extends DataClass implements Insertable<MezmurRendition> {
  final String id;
  final String mezmurId;
  final String languageCode;
  final String languageName;
  final String languageNativeName;
  final String renditionType;
  final String title;
  final String? subtitle;
  final int publicationVersion;
  final bool isVerified;
  const MezmurRendition({
    required this.id,
    required this.mezmurId,
    required this.languageCode,
    required this.languageName,
    required this.languageNativeName,
    required this.renditionType,
    required this.title,
    this.subtitle,
    required this.publicationVersion,
    required this.isVerified,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mezmur_id'] = Variable<String>(mezmurId);
    map['language_code'] = Variable<String>(languageCode);
    map['language_name'] = Variable<String>(languageName);
    map['language_native_name'] = Variable<String>(languageNativeName);
    map['rendition_type'] = Variable<String>(renditionType);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || subtitle != null) {
      map['subtitle'] = Variable<String>(subtitle);
    }
    map['publication_version'] = Variable<int>(publicationVersion);
    map['is_verified'] = Variable<bool>(isVerified);
    return map;
  }

  MezmurRenditionsCompanion toCompanion(bool nullToAbsent) {
    return MezmurRenditionsCompanion(
      id: Value(id),
      mezmurId: Value(mezmurId),
      languageCode: Value(languageCode),
      languageName: Value(languageName),
      languageNativeName: Value(languageNativeName),
      renditionType: Value(renditionType),
      title: Value(title),
      subtitle: subtitle == null && nullToAbsent
          ? const Value.absent()
          : Value(subtitle),
      publicationVersion: Value(publicationVersion),
      isVerified: Value(isVerified),
    );
  }

  factory MezmurRendition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MezmurRendition(
      id: serializer.fromJson<String>(json['id']),
      mezmurId: serializer.fromJson<String>(json['mezmurId']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      languageName: serializer.fromJson<String>(json['languageName']),
      languageNativeName: serializer.fromJson<String>(
        json['languageNativeName'],
      ),
      renditionType: serializer.fromJson<String>(json['renditionType']),
      title: serializer.fromJson<String>(json['title']),
      subtitle: serializer.fromJson<String?>(json['subtitle']),
      publicationVersion: serializer.fromJson<int>(json['publicationVersion']),
      isVerified: serializer.fromJson<bool>(json['isVerified']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mezmurId': serializer.toJson<String>(mezmurId),
      'languageCode': serializer.toJson<String>(languageCode),
      'languageName': serializer.toJson<String>(languageName),
      'languageNativeName': serializer.toJson<String>(languageNativeName),
      'renditionType': serializer.toJson<String>(renditionType),
      'title': serializer.toJson<String>(title),
      'subtitle': serializer.toJson<String?>(subtitle),
      'publicationVersion': serializer.toJson<int>(publicationVersion),
      'isVerified': serializer.toJson<bool>(isVerified),
    };
  }

  MezmurRendition copyWith({
    String? id,
    String? mezmurId,
    String? languageCode,
    String? languageName,
    String? languageNativeName,
    String? renditionType,
    String? title,
    Value<String?> subtitle = const Value.absent(),
    int? publicationVersion,
    bool? isVerified,
  }) => MezmurRendition(
    id: id ?? this.id,
    mezmurId: mezmurId ?? this.mezmurId,
    languageCode: languageCode ?? this.languageCode,
    languageName: languageName ?? this.languageName,
    languageNativeName: languageNativeName ?? this.languageNativeName,
    renditionType: renditionType ?? this.renditionType,
    title: title ?? this.title,
    subtitle: subtitle.present ? subtitle.value : this.subtitle,
    publicationVersion: publicationVersion ?? this.publicationVersion,
    isVerified: isVerified ?? this.isVerified,
  );
  MezmurRendition copyWithCompanion(MezmurRenditionsCompanion data) {
    return MezmurRendition(
      id: data.id.present ? data.id.value : this.id,
      mezmurId: data.mezmurId.present ? data.mezmurId.value : this.mezmurId,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      languageName: data.languageName.present
          ? data.languageName.value
          : this.languageName,
      languageNativeName: data.languageNativeName.present
          ? data.languageNativeName.value
          : this.languageNativeName,
      renditionType: data.renditionType.present
          ? data.renditionType.value
          : this.renditionType,
      title: data.title.present ? data.title.value : this.title,
      subtitle: data.subtitle.present ? data.subtitle.value : this.subtitle,
      publicationVersion: data.publicationVersion.present
          ? data.publicationVersion.value
          : this.publicationVersion,
      isVerified: data.isVerified.present
          ? data.isVerified.value
          : this.isVerified,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MezmurRendition(')
          ..write('id: $id, ')
          ..write('mezmurId: $mezmurId, ')
          ..write('languageCode: $languageCode, ')
          ..write('languageName: $languageName, ')
          ..write('languageNativeName: $languageNativeName, ')
          ..write('renditionType: $renditionType, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('publicationVersion: $publicationVersion, ')
          ..write('isVerified: $isVerified')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mezmurId,
    languageCode,
    languageName,
    languageNativeName,
    renditionType,
    title,
    subtitle,
    publicationVersion,
    isVerified,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MezmurRendition &&
          other.id == this.id &&
          other.mezmurId == this.mezmurId &&
          other.languageCode == this.languageCode &&
          other.languageName == this.languageName &&
          other.languageNativeName == this.languageNativeName &&
          other.renditionType == this.renditionType &&
          other.title == this.title &&
          other.subtitle == this.subtitle &&
          other.publicationVersion == this.publicationVersion &&
          other.isVerified == this.isVerified);
}

class MezmurRenditionsCompanion extends UpdateCompanion<MezmurRendition> {
  final Value<String> id;
  final Value<String> mezmurId;
  final Value<String> languageCode;
  final Value<String> languageName;
  final Value<String> languageNativeName;
  final Value<String> renditionType;
  final Value<String> title;
  final Value<String?> subtitle;
  final Value<int> publicationVersion;
  final Value<bool> isVerified;
  final Value<int> rowid;
  const MezmurRenditionsCompanion({
    this.id = const Value.absent(),
    this.mezmurId = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.languageName = const Value.absent(),
    this.languageNativeName = const Value.absent(),
    this.renditionType = const Value.absent(),
    this.title = const Value.absent(),
    this.subtitle = const Value.absent(),
    this.publicationVersion = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MezmurRenditionsCompanion.insert({
    required String id,
    required String mezmurId,
    required String languageCode,
    required String languageName,
    required String languageNativeName,
    this.renditionType = const Value.absent(),
    required String title,
    this.subtitle = const Value.absent(),
    this.publicationVersion = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mezmurId = Value(mezmurId),
       languageCode = Value(languageCode),
       languageName = Value(languageName),
       languageNativeName = Value(languageNativeName),
       title = Value(title);
  static Insertable<MezmurRendition> custom({
    Expression<String>? id,
    Expression<String>? mezmurId,
    Expression<String>? languageCode,
    Expression<String>? languageName,
    Expression<String>? languageNativeName,
    Expression<String>? renditionType,
    Expression<String>? title,
    Expression<String>? subtitle,
    Expression<int>? publicationVersion,
    Expression<bool>? isVerified,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mezmurId != null) 'mezmur_id': mezmurId,
      if (languageCode != null) 'language_code': languageCode,
      if (languageName != null) 'language_name': languageName,
      if (languageNativeName != null)
        'language_native_name': languageNativeName,
      if (renditionType != null) 'rendition_type': renditionType,
      if (title != null) 'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      if (publicationVersion != null) 'publication_version': publicationVersion,
      if (isVerified != null) 'is_verified': isVerified,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MezmurRenditionsCompanion copyWith({
    Value<String>? id,
    Value<String>? mezmurId,
    Value<String>? languageCode,
    Value<String>? languageName,
    Value<String>? languageNativeName,
    Value<String>? renditionType,
    Value<String>? title,
    Value<String?>? subtitle,
    Value<int>? publicationVersion,
    Value<bool>? isVerified,
    Value<int>? rowid,
  }) {
    return MezmurRenditionsCompanion(
      id: id ?? this.id,
      mezmurId: mezmurId ?? this.mezmurId,
      languageCode: languageCode ?? this.languageCode,
      languageName: languageName ?? this.languageName,
      languageNativeName: languageNativeName ?? this.languageNativeName,
      renditionType: renditionType ?? this.renditionType,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      publicationVersion: publicationVersion ?? this.publicationVersion,
      isVerified: isVerified ?? this.isVerified,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mezmurId.present) {
      map['mezmur_id'] = Variable<String>(mezmurId.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (languageName.present) {
      map['language_name'] = Variable<String>(languageName.value);
    }
    if (languageNativeName.present) {
      map['language_native_name'] = Variable<String>(languageNativeName.value);
    }
    if (renditionType.present) {
      map['rendition_type'] = Variable<String>(renditionType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (subtitle.present) {
      map['subtitle'] = Variable<String>(subtitle.value);
    }
    if (publicationVersion.present) {
      map['publication_version'] = Variable<int>(publicationVersion.value);
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MezmurRenditionsCompanion(')
          ..write('id: $id, ')
          ..write('mezmurId: $mezmurId, ')
          ..write('languageCode: $languageCode, ')
          ..write('languageName: $languageName, ')
          ..write('languageNativeName: $languageNativeName, ')
          ..write('renditionType: $renditionType, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('publicationVersion: $publicationVersion, ')
          ..write('isVerified: $isVerified, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LyricSectionsTable extends LyricSections
    with TableInfo<$LyricSectionsTable, LyricSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LyricSectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _renditionIdMeta = const VerificationMeta(
    'renditionId',
  );
  @override
  late final GeneratedColumn<String> renditionId = GeneratedColumn<String>(
    'rendition_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mezmur_renditions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sectionNumberMeta = const VerificationMeta(
    'sectionNumber',
  );
  @override
  late final GeneratedColumn<int> sectionNumber = GeneratedColumn<int>(
    'section_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionTypeMeta = const VerificationMeta(
    'sectionType',
  );
  @override
  late final GeneratedColumn<String> sectionType = GeneratedColumn<String>(
    'section_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('VERSE'),
  );
  static const VerificationMeta _textContentMeta = const VerificationMeta(
    'textContent',
  );
  @override
  late final GeneratedColumn<String> textContent = GeneratedColumn<String>(
    'text_content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    renditionId,
    sectionNumber,
    sectionType,
    textContent,
    displayOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lyric_sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<LyricSection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('rendition_id')) {
      context.handle(
        _renditionIdMeta,
        renditionId.isAcceptableOrUnknown(
          data['rendition_id']!,
          _renditionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_renditionIdMeta);
    }
    if (data.containsKey('section_number')) {
      context.handle(
        _sectionNumberMeta,
        sectionNumber.isAcceptableOrUnknown(
          data['section_number']!,
          _sectionNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sectionNumberMeta);
    }
    if (data.containsKey('section_type')) {
      context.handle(
        _sectionTypeMeta,
        sectionType.isAcceptableOrUnknown(
          data['section_type']!,
          _sectionTypeMeta,
        ),
      );
    }
    if (data.containsKey('text_content')) {
      context.handle(
        _textContentMeta,
        textContent.isAcceptableOrUnknown(
          data['text_content']!,
          _textContentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_textContentMeta);
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LyricSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LyricSection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      renditionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rendition_id'],
      )!,
      sectionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}section_number'],
      )!,
      sectionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section_type'],
      )!,
      textContent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_content'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
    );
  }

  @override
  $LyricSectionsTable createAlias(String alias) {
    return $LyricSectionsTable(attachedDatabase, alias);
  }
}

class LyricSection extends DataClass implements Insertable<LyricSection> {
  final String id;
  final String renditionId;
  final int sectionNumber;
  final String sectionType;
  final String textContent;
  final int displayOrder;
  const LyricSection({
    required this.id,
    required this.renditionId,
    required this.sectionNumber,
    required this.sectionType,
    required this.textContent,
    required this.displayOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['rendition_id'] = Variable<String>(renditionId);
    map['section_number'] = Variable<int>(sectionNumber);
    map['section_type'] = Variable<String>(sectionType);
    map['text_content'] = Variable<String>(textContent);
    map['display_order'] = Variable<int>(displayOrder);
    return map;
  }

  LyricSectionsCompanion toCompanion(bool nullToAbsent) {
    return LyricSectionsCompanion(
      id: Value(id),
      renditionId: Value(renditionId),
      sectionNumber: Value(sectionNumber),
      sectionType: Value(sectionType),
      textContent: Value(textContent),
      displayOrder: Value(displayOrder),
    );
  }

  factory LyricSection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LyricSection(
      id: serializer.fromJson<String>(json['id']),
      renditionId: serializer.fromJson<String>(json['renditionId']),
      sectionNumber: serializer.fromJson<int>(json['sectionNumber']),
      sectionType: serializer.fromJson<String>(json['sectionType']),
      textContent: serializer.fromJson<String>(json['textContent']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'renditionId': serializer.toJson<String>(renditionId),
      'sectionNumber': serializer.toJson<int>(sectionNumber),
      'sectionType': serializer.toJson<String>(sectionType),
      'textContent': serializer.toJson<String>(textContent),
      'displayOrder': serializer.toJson<int>(displayOrder),
    };
  }

  LyricSection copyWith({
    String? id,
    String? renditionId,
    int? sectionNumber,
    String? sectionType,
    String? textContent,
    int? displayOrder,
  }) => LyricSection(
    id: id ?? this.id,
    renditionId: renditionId ?? this.renditionId,
    sectionNumber: sectionNumber ?? this.sectionNumber,
    sectionType: sectionType ?? this.sectionType,
    textContent: textContent ?? this.textContent,
    displayOrder: displayOrder ?? this.displayOrder,
  );
  LyricSection copyWithCompanion(LyricSectionsCompanion data) {
    return LyricSection(
      id: data.id.present ? data.id.value : this.id,
      renditionId: data.renditionId.present
          ? data.renditionId.value
          : this.renditionId,
      sectionNumber: data.sectionNumber.present
          ? data.sectionNumber.value
          : this.sectionNumber,
      sectionType: data.sectionType.present
          ? data.sectionType.value
          : this.sectionType,
      textContent: data.textContent.present
          ? data.textContent.value
          : this.textContent,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LyricSection(')
          ..write('id: $id, ')
          ..write('renditionId: $renditionId, ')
          ..write('sectionNumber: $sectionNumber, ')
          ..write('sectionType: $sectionType, ')
          ..write('textContent: $textContent, ')
          ..write('displayOrder: $displayOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    renditionId,
    sectionNumber,
    sectionType,
    textContent,
    displayOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LyricSection &&
          other.id == this.id &&
          other.renditionId == this.renditionId &&
          other.sectionNumber == this.sectionNumber &&
          other.sectionType == this.sectionType &&
          other.textContent == this.textContent &&
          other.displayOrder == this.displayOrder);
}

class LyricSectionsCompanion extends UpdateCompanion<LyricSection> {
  final Value<String> id;
  final Value<String> renditionId;
  final Value<int> sectionNumber;
  final Value<String> sectionType;
  final Value<String> textContent;
  final Value<int> displayOrder;
  final Value<int> rowid;
  const LyricSectionsCompanion({
    this.id = const Value.absent(),
    this.renditionId = const Value.absent(),
    this.sectionNumber = const Value.absent(),
    this.sectionType = const Value.absent(),
    this.textContent = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LyricSectionsCompanion.insert({
    required String id,
    required String renditionId,
    required int sectionNumber,
    this.sectionType = const Value.absent(),
    required String textContent,
    required int displayOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       renditionId = Value(renditionId),
       sectionNumber = Value(sectionNumber),
       textContent = Value(textContent),
       displayOrder = Value(displayOrder);
  static Insertable<LyricSection> custom({
    Expression<String>? id,
    Expression<String>? renditionId,
    Expression<int>? sectionNumber,
    Expression<String>? sectionType,
    Expression<String>? textContent,
    Expression<int>? displayOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (renditionId != null) 'rendition_id': renditionId,
      if (sectionNumber != null) 'section_number': sectionNumber,
      if (sectionType != null) 'section_type': sectionType,
      if (textContent != null) 'text_content': textContent,
      if (displayOrder != null) 'display_order': displayOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LyricSectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? renditionId,
    Value<int>? sectionNumber,
    Value<String>? sectionType,
    Value<String>? textContent,
    Value<int>? displayOrder,
    Value<int>? rowid,
  }) {
    return LyricSectionsCompanion(
      id: id ?? this.id,
      renditionId: renditionId ?? this.renditionId,
      sectionNumber: sectionNumber ?? this.sectionNumber,
      sectionType: sectionType ?? this.sectionType,
      textContent: textContent ?? this.textContent,
      displayOrder: displayOrder ?? this.displayOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (renditionId.present) {
      map['rendition_id'] = Variable<String>(renditionId.value);
    }
    if (sectionNumber.present) {
      map['section_number'] = Variable<int>(sectionNumber.value);
    }
    if (sectionType.present) {
      map['section_type'] = Variable<String>(sectionType.value);
    }
    if (textContent.present) {
      map['text_content'] = Variable<String>(textContent.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LyricSectionsCompanion(')
          ..write('id: $id, ')
          ..write('renditionId: $renditionId, ')
          ..write('sectionNumber: $sectionNumber, ')
          ..write('sectionType: $sectionType, ')
          ..write('textContent: $textContent, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mezmurIdMeta = const VerificationMeta(
    'mezmurId',
  );
  @override
  late final GeneratedColumn<String> mezmurId = GeneratedColumn<String>(
    'mezmur_id',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [mezmurId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mezmur_id')) {
      context.handle(
        _mezmurIdMeta,
        mezmurId.isAcceptableOrUnknown(data['mezmur_id']!, _mezmurIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mezmurIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mezmurId};
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      mezmurId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mezmur_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final String mezmurId;
  final DateTime createdAt;
  const Favorite({required this.mezmurId, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mezmur_id'] = Variable<String>(mezmurId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      mezmurId: Value(mezmurId),
      createdAt: Value(createdAt),
    );
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(
      mezmurId: serializer.fromJson<String>(json['mezmurId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mezmurId': serializer.toJson<String>(mezmurId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Favorite copyWith({String? mezmurId, DateTime? createdAt}) => Favorite(
    mezmurId: mezmurId ?? this.mezmurId,
    createdAt: createdAt ?? this.createdAt,
  );
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      mezmurId: data.mezmurId.present ? data.mezmurId.value : this.mezmurId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('mezmurId: $mezmurId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(mezmurId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite &&
          other.mezmurId == this.mezmurId &&
          other.createdAt == this.createdAt);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<String> mezmurId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FavoritesCompanion({
    this.mezmurId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoritesCompanion.insert({
    required String mezmurId,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : mezmurId = Value(mezmurId);
  static Insertable<Favorite> custom({
    Expression<String>? mezmurId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mezmurId != null) 'mezmur_id': mezmurId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoritesCompanion copyWith({
    Value<String>? mezmurId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FavoritesCompanion(
      mezmurId: mezmurId ?? this.mezmurId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mezmurId.present) {
      map['mezmur_id'] = Variable<String>(mezmurId.value);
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
    return (StringBuffer('FavoritesCompanion(')
          ..write('mezmurId: $mezmurId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlaylistsTable extends Playlists
    with TableInfo<$PlaylistsTable, Playlist> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlists';
  @override
  VerificationContext validateIntegrity(
    Insertable<Playlist> instance, {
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
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Playlist map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Playlist(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PlaylistsTable createAlias(String alias) {
    return $PlaylistsTable(attachedDatabase, alias);
  }
}

class Playlist extends DataClass implements Insertable<Playlist> {
  final String id;
  final String name;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Playlist({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlaylistsCompanion toCompanion(bool nullToAbsent) {
    return PlaylistsCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Playlist.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Playlist(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Playlist copyWith({
    String? id,
    String? name,
    Value<String?> description = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Playlist(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Playlist copyWithCompanion(PlaylistsCompanion data) {
    return Playlist(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Playlist(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Playlist &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PlaylistsCompanion extends UpdateCompanion<Playlist> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlaylistsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlaylistsCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<Playlist> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlaylistsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PlaylistsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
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
    return (StringBuffer('PlaylistsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlaylistItemsTable extends PlaylistItems
    with TableInfo<$PlaylistItemsTable, PlaylistItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _playlistIdMeta = const VerificationMeta(
    'playlistId',
  );
  @override
  late final GeneratedColumn<String> playlistId = GeneratedColumn<String>(
    'playlist_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES playlists (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _mezmurIdMeta = const VerificationMeta(
    'mezmurId',
  );
  @override
  late final GeneratedColumn<String> mezmurId = GeneratedColumn<String>(
    'mezmur_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    playlistId,
    mezmurId,
    position,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('playlist_id')) {
      context.handle(
        _playlistIdMeta,
        playlistId.isAcceptableOrUnknown(data['playlist_id']!, _playlistIdMeta),
      );
    } else if (isInserting) {
      context.missing(_playlistIdMeta);
    }
    if (data.containsKey('mezmur_id')) {
      context.handle(
        _mezmurIdMeta,
        mezmurId.isAcceptableOrUnknown(data['mezmur_id']!, _mezmurIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mezmurIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      playlistId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}playlist_id'],
      )!,
      mezmurId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mezmur_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $PlaylistItemsTable createAlias(String alias) {
    return $PlaylistItemsTable(attachedDatabase, alias);
  }
}

class PlaylistItem extends DataClass implements Insertable<PlaylistItem> {
  final String id;
  final String playlistId;
  final String mezmurId;
  final int position;
  final DateTime addedAt;
  const PlaylistItem({
    required this.id,
    required this.playlistId,
    required this.mezmurId,
    required this.position,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['playlist_id'] = Variable<String>(playlistId);
    map['mezmur_id'] = Variable<String>(mezmurId);
    map['position'] = Variable<int>(position);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  PlaylistItemsCompanion toCompanion(bool nullToAbsent) {
    return PlaylistItemsCompanion(
      id: Value(id),
      playlistId: Value(playlistId),
      mezmurId: Value(mezmurId),
      position: Value(position),
      addedAt: Value(addedAt),
    );
  }

  factory PlaylistItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaylistItem(
      id: serializer.fromJson<String>(json['id']),
      playlistId: serializer.fromJson<String>(json['playlistId']),
      mezmurId: serializer.fromJson<String>(json['mezmurId']),
      position: serializer.fromJson<int>(json['position']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'playlistId': serializer.toJson<String>(playlistId),
      'mezmurId': serializer.toJson<String>(mezmurId),
      'position': serializer.toJson<int>(position),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  PlaylistItem copyWith({
    String? id,
    String? playlistId,
    String? mezmurId,
    int? position,
    DateTime? addedAt,
  }) => PlaylistItem(
    id: id ?? this.id,
    playlistId: playlistId ?? this.playlistId,
    mezmurId: mezmurId ?? this.mezmurId,
    position: position ?? this.position,
    addedAt: addedAt ?? this.addedAt,
  );
  PlaylistItem copyWithCompanion(PlaylistItemsCompanion data) {
    return PlaylistItem(
      id: data.id.present ? data.id.value : this.id,
      playlistId: data.playlistId.present
          ? data.playlistId.value
          : this.playlistId,
      mezmurId: data.mezmurId.present ? data.mezmurId.value : this.mezmurId,
      position: data.position.present ? data.position.value : this.position,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistItem(')
          ..write('id: $id, ')
          ..write('playlistId: $playlistId, ')
          ..write('mezmurId: $mezmurId, ')
          ..write('position: $position, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, playlistId, mezmurId, position, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaylistItem &&
          other.id == this.id &&
          other.playlistId == this.playlistId &&
          other.mezmurId == this.mezmurId &&
          other.position == this.position &&
          other.addedAt == this.addedAt);
}

class PlaylistItemsCompanion extends UpdateCompanion<PlaylistItem> {
  final Value<String> id;
  final Value<String> playlistId;
  final Value<String> mezmurId;
  final Value<int> position;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const PlaylistItemsCompanion({
    this.id = const Value.absent(),
    this.playlistId = const Value.absent(),
    this.mezmurId = const Value.absent(),
    this.position = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlaylistItemsCompanion.insert({
    required String id,
    required String playlistId,
    required String mezmurId,
    required int position,
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       playlistId = Value(playlistId),
       mezmurId = Value(mezmurId),
       position = Value(position);
  static Insertable<PlaylistItem> custom({
    Expression<String>? id,
    Expression<String>? playlistId,
    Expression<String>? mezmurId,
    Expression<int>? position,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (playlistId != null) 'playlist_id': playlistId,
      if (mezmurId != null) 'mezmur_id': mezmurId,
      if (position != null) 'position': position,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlaylistItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? playlistId,
    Value<String>? mezmurId,
    Value<int>? position,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return PlaylistItemsCompanion(
      id: id ?? this.id,
      playlistId: playlistId ?? this.playlistId,
      mezmurId: mezmurId ?? this.mezmurId,
      position: position ?? this.position,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (playlistId.present) {
      map['playlist_id'] = Variable<String>(playlistId.value);
    }
    if (mezmurId.present) {
      map['mezmur_id'] = Variable<String>(mezmurId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistItemsCompanion(')
          ..write('id: $id, ')
          ..write('playlistId: $playlistId, ')
          ..write('mezmurId: $mezmurId, ')
          ..write('position: $position, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReadingHistoryTable extends ReadingHistory
    with TableInfo<$ReadingHistoryTable, ReadingHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadingHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mezmurIdMeta = const VerificationMeta(
    'mezmurId',
  );
  @override
  late final GeneratedColumn<String> mezmurId = GeneratedColumn<String>(
    'mezmur_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastReadAtMeta = const VerificationMeta(
    'lastReadAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastReadAt = GeneratedColumn<DateTime>(
    'last_read_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [mezmurId, lastReadAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reading_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mezmur_id')) {
      context.handle(
        _mezmurIdMeta,
        mezmurId.isAcceptableOrUnknown(data['mezmur_id']!, _mezmurIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mezmurIdMeta);
    }
    if (data.containsKey('last_read_at')) {
      context.handle(
        _lastReadAtMeta,
        lastReadAt.isAcceptableOrUnknown(
          data['last_read_at']!,
          _lastReadAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mezmurId};
  @override
  ReadingHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingHistoryData(
      mezmurId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mezmur_id'],
      )!,
      lastReadAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_read_at'],
      )!,
    );
  }

  @override
  $ReadingHistoryTable createAlias(String alias) {
    return $ReadingHistoryTable(attachedDatabase, alias);
  }
}

class ReadingHistoryData extends DataClass
    implements Insertable<ReadingHistoryData> {
  final String mezmurId;
  final DateTime lastReadAt;
  const ReadingHistoryData({required this.mezmurId, required this.lastReadAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mezmur_id'] = Variable<String>(mezmurId);
    map['last_read_at'] = Variable<DateTime>(lastReadAt);
    return map;
  }

  ReadingHistoryCompanion toCompanion(bool nullToAbsent) {
    return ReadingHistoryCompanion(
      mezmurId: Value(mezmurId),
      lastReadAt: Value(lastReadAt),
    );
  }

  factory ReadingHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingHistoryData(
      mezmurId: serializer.fromJson<String>(json['mezmurId']),
      lastReadAt: serializer.fromJson<DateTime>(json['lastReadAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mezmurId': serializer.toJson<String>(mezmurId),
      'lastReadAt': serializer.toJson<DateTime>(lastReadAt),
    };
  }

  ReadingHistoryData copyWith({String? mezmurId, DateTime? lastReadAt}) =>
      ReadingHistoryData(
        mezmurId: mezmurId ?? this.mezmurId,
        lastReadAt: lastReadAt ?? this.lastReadAt,
      );
  ReadingHistoryData copyWithCompanion(ReadingHistoryCompanion data) {
    return ReadingHistoryData(
      mezmurId: data.mezmurId.present ? data.mezmurId.value : this.mezmurId,
      lastReadAt: data.lastReadAt.present
          ? data.lastReadAt.value
          : this.lastReadAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingHistoryData(')
          ..write('mezmurId: $mezmurId, ')
          ..write('lastReadAt: $lastReadAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(mezmurId, lastReadAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingHistoryData &&
          other.mezmurId == this.mezmurId &&
          other.lastReadAt == this.lastReadAt);
}

class ReadingHistoryCompanion extends UpdateCompanion<ReadingHistoryData> {
  final Value<String> mezmurId;
  final Value<DateTime> lastReadAt;
  final Value<int> rowid;
  const ReadingHistoryCompanion({
    this.mezmurId = const Value.absent(),
    this.lastReadAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadingHistoryCompanion.insert({
    required String mezmurId,
    this.lastReadAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : mezmurId = Value(mezmurId);
  static Insertable<ReadingHistoryData> custom({
    Expression<String>? mezmurId,
    Expression<DateTime>? lastReadAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mezmurId != null) 'mezmur_id': mezmurId,
      if (lastReadAt != null) 'last_read_at': lastReadAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadingHistoryCompanion copyWith({
    Value<String>? mezmurId,
    Value<DateTime>? lastReadAt,
    Value<int>? rowid,
  }) {
    return ReadingHistoryCompanion(
      mezmurId: mezmurId ?? this.mezmurId,
      lastReadAt: lastReadAt ?? this.lastReadAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mezmurId.present) {
      map['mezmur_id'] = Variable<String>(mezmurId.value);
    }
    if (lastReadAt.present) {
      map['last_read_at'] = Variable<DateTime>(lastReadAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingHistoryCompanion(')
          ..write('mezmurId: $mezmurId, ')
          ..write('lastReadAt: $lastReadAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStateTable extends SyncState
    with TableInfo<$SyncStateTable, SyncStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastCursorMeta = const VerificationMeta(
    'lastCursor',
  );
  @override
  late final GeneratedColumn<int> lastCursor = GeneratedColumn<int>(
    'last_cursor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMessageMeta = const VerificationMeta(
    'statusMessage',
  );
  @override
  late final GeneratedColumn<String> statusMessage = GeneratedColumn<String>(
    'status_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lastCursor,
    lastSyncedAt,
    statusMessage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('last_cursor')) {
      context.handle(
        _lastCursorMeta,
        lastCursor.isAcceptableOrUnknown(data['last_cursor']!, _lastCursorMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    if (data.containsKey('status_message')) {
      context.handle(
        _statusMessageMeta,
        statusMessage.isAcceptableOrUnknown(
          data['status_message']!,
          _statusMessageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lastCursor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_cursor'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
      statusMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status_message'],
      ),
    );
  }

  @override
  $SyncStateTable createAlias(String alias) {
    return $SyncStateTable(attachedDatabase, alias);
  }
}

class SyncStateData extends DataClass implements Insertable<SyncStateData> {
  final int id;
  final int lastCursor;
  final DateTime? lastSyncedAt;
  final String? statusMessage;
  const SyncStateData({
    required this.id,
    required this.lastCursor,
    this.lastSyncedAt,
    this.statusMessage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['last_cursor'] = Variable<int>(lastCursor);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    if (!nullToAbsent || statusMessage != null) {
      map['status_message'] = Variable<String>(statusMessage);
    }
    return map;
  }

  SyncStateCompanion toCompanion(bool nullToAbsent) {
    return SyncStateCompanion(
      id: Value(id),
      lastCursor: Value(lastCursor),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      statusMessage: statusMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(statusMessage),
    );
  }

  factory SyncStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateData(
      id: serializer.fromJson<int>(json['id']),
      lastCursor: serializer.fromJson<int>(json['lastCursor']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      statusMessage: serializer.fromJson<String?>(json['statusMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lastCursor': serializer.toJson<int>(lastCursor),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'statusMessage': serializer.toJson<String?>(statusMessage),
    };
  }

  SyncStateData copyWith({
    int? id,
    int? lastCursor,
    Value<DateTime?> lastSyncedAt = const Value.absent(),
    Value<String?> statusMessage = const Value.absent(),
  }) => SyncStateData(
    id: id ?? this.id,
    lastCursor: lastCursor ?? this.lastCursor,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    statusMessage: statusMessage.present
        ? statusMessage.value
        : this.statusMessage,
  );
  SyncStateData copyWithCompanion(SyncStateCompanion data) {
    return SyncStateData(
      id: data.id.present ? data.id.value : this.id,
      lastCursor: data.lastCursor.present
          ? data.lastCursor.value
          : this.lastCursor,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      statusMessage: data.statusMessage.present
          ? data.statusMessage.value
          : this.statusMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateData(')
          ..write('id: $id, ')
          ..write('lastCursor: $lastCursor, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('statusMessage: $statusMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, lastCursor, lastSyncedAt, statusMessage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateData &&
          other.id == this.id &&
          other.lastCursor == this.lastCursor &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.statusMessage == this.statusMessage);
}

class SyncStateCompanion extends UpdateCompanion<SyncStateData> {
  final Value<int> id;
  final Value<int> lastCursor;
  final Value<DateTime?> lastSyncedAt;
  final Value<String?> statusMessage;
  const SyncStateCompanion({
    this.id = const Value.absent(),
    this.lastCursor = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.statusMessage = const Value.absent(),
  });
  SyncStateCompanion.insert({
    this.id = const Value.absent(),
    this.lastCursor = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.statusMessage = const Value.absent(),
  });
  static Insertable<SyncStateData> custom({
    Expression<int>? id,
    Expression<int>? lastCursor,
    Expression<DateTime>? lastSyncedAt,
    Expression<String>? statusMessage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lastCursor != null) 'last_cursor': lastCursor,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (statusMessage != null) 'status_message': statusMessage,
    });
  }

  SyncStateCompanion copyWith({
    Value<int>? id,
    Value<int>? lastCursor,
    Value<DateTime?>? lastSyncedAt,
    Value<String?>? statusMessage,
  }) {
    return SyncStateCompanion(
      id: id ?? this.id,
      lastCursor: lastCursor ?? this.lastCursor,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastCursor.present) {
      map['last_cursor'] = Variable<int>(lastCursor.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (statusMessage.present) {
      map['status_message'] = Variable<String>(statusMessage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateCompanion(')
          ..write('id: $id, ')
          ..write('lastCursor: $lastCursor, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('statusMessage: $statusMessage')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  const AppSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSetting copyWith({String? key, String? value}) =>
      AppSetting(key: key ?? this.key, value: value ?? this.value);
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContributionOutboxTable extends ContributionOutbox
    with TableInfo<$ContributionOutboxTable, ContributionOutboxData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContributionOutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mezmurIdMeta = const VerificationMeta(
    'mezmurId',
  );
  @override
  late final GeneratedColumn<String> mezmurId = GeneratedColumn<String>(
    'mezmur_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lyricTextMeta = const VerificationMeta(
    'lyricText',
  );
  @override
  late final GeneratedColumn<String> lyricText = GeneratedColumn<String>(
    'lyric_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceInfoMeta = const VerificationMeta(
    'sourceInfo',
  );
  @override
  late final GeneratedColumn<String> sourceInfo = GeneratedColumn<String>(
    'source_info',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mezmurId,
    title,
    languageCode,
    lyricText,
    sourceInfo,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contribution_outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContributionOutboxData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mezmur_id')) {
      context.handle(
        _mezmurIdMeta,
        mezmurId.isAcceptableOrUnknown(data['mezmur_id']!, _mezmurIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_languageCodeMeta);
    }
    if (data.containsKey('lyric_text')) {
      context.handle(
        _lyricTextMeta,
        lyricText.isAcceptableOrUnknown(data['lyric_text']!, _lyricTextMeta),
      );
    } else if (isInserting) {
      context.missing(_lyricTextMeta);
    }
    if (data.containsKey('source_info')) {
      context.handle(
        _sourceInfoMeta,
        sourceInfo.isAcceptableOrUnknown(data['source_info']!, _sourceInfoMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContributionOutboxData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContributionOutboxData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mezmurId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mezmur_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      lyricText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lyric_text'],
      )!,
      sourceInfo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_info'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ContributionOutboxTable createAlias(String alias) {
    return $ContributionOutboxTable(attachedDatabase, alias);
  }
}

class ContributionOutboxData extends DataClass
    implements Insertable<ContributionOutboxData> {
  final String id;
  final String? mezmurId;
  final String title;
  final String languageCode;
  final String lyricText;
  final String? sourceInfo;
  final String status;
  final DateTime createdAt;
  const ContributionOutboxData({
    required this.id,
    this.mezmurId,
    required this.title,
    required this.languageCode,
    required this.lyricText,
    this.sourceInfo,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || mezmurId != null) {
      map['mezmur_id'] = Variable<String>(mezmurId);
    }
    map['title'] = Variable<String>(title);
    map['language_code'] = Variable<String>(languageCode);
    map['lyric_text'] = Variable<String>(lyricText);
    if (!nullToAbsent || sourceInfo != null) {
      map['source_info'] = Variable<String>(sourceInfo);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ContributionOutboxCompanion toCompanion(bool nullToAbsent) {
    return ContributionOutboxCompanion(
      id: Value(id),
      mezmurId: mezmurId == null && nullToAbsent
          ? const Value.absent()
          : Value(mezmurId),
      title: Value(title),
      languageCode: Value(languageCode),
      lyricText: Value(lyricText),
      sourceInfo: sourceInfo == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceInfo),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory ContributionOutboxData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContributionOutboxData(
      id: serializer.fromJson<String>(json['id']),
      mezmurId: serializer.fromJson<String?>(json['mezmurId']),
      title: serializer.fromJson<String>(json['title']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      lyricText: serializer.fromJson<String>(json['lyricText']),
      sourceInfo: serializer.fromJson<String?>(json['sourceInfo']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mezmurId': serializer.toJson<String?>(mezmurId),
      'title': serializer.toJson<String>(title),
      'languageCode': serializer.toJson<String>(languageCode),
      'lyricText': serializer.toJson<String>(lyricText),
      'sourceInfo': serializer.toJson<String?>(sourceInfo),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ContributionOutboxData copyWith({
    String? id,
    Value<String?> mezmurId = const Value.absent(),
    String? title,
    String? languageCode,
    String? lyricText,
    Value<String?> sourceInfo = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => ContributionOutboxData(
    id: id ?? this.id,
    mezmurId: mezmurId.present ? mezmurId.value : this.mezmurId,
    title: title ?? this.title,
    languageCode: languageCode ?? this.languageCode,
    lyricText: lyricText ?? this.lyricText,
    sourceInfo: sourceInfo.present ? sourceInfo.value : this.sourceInfo,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  ContributionOutboxData copyWithCompanion(ContributionOutboxCompanion data) {
    return ContributionOutboxData(
      id: data.id.present ? data.id.value : this.id,
      mezmurId: data.mezmurId.present ? data.mezmurId.value : this.mezmurId,
      title: data.title.present ? data.title.value : this.title,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      lyricText: data.lyricText.present ? data.lyricText.value : this.lyricText,
      sourceInfo: data.sourceInfo.present
          ? data.sourceInfo.value
          : this.sourceInfo,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContributionOutboxData(')
          ..write('id: $id, ')
          ..write('mezmurId: $mezmurId, ')
          ..write('title: $title, ')
          ..write('languageCode: $languageCode, ')
          ..write('lyricText: $lyricText, ')
          ..write('sourceInfo: $sourceInfo, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mezmurId,
    title,
    languageCode,
    lyricText,
    sourceInfo,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContributionOutboxData &&
          other.id == this.id &&
          other.mezmurId == this.mezmurId &&
          other.title == this.title &&
          other.languageCode == this.languageCode &&
          other.lyricText == this.lyricText &&
          other.sourceInfo == this.sourceInfo &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class ContributionOutboxCompanion
    extends UpdateCompanion<ContributionOutboxData> {
  final Value<String> id;
  final Value<String?> mezmurId;
  final Value<String> title;
  final Value<String> languageCode;
  final Value<String> lyricText;
  final Value<String?> sourceInfo;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ContributionOutboxCompanion({
    this.id = const Value.absent(),
    this.mezmurId = const Value.absent(),
    this.title = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.lyricText = const Value.absent(),
    this.sourceInfo = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContributionOutboxCompanion.insert({
    required String id,
    this.mezmurId = const Value.absent(),
    required String title,
    required String languageCode,
    required String lyricText,
    this.sourceInfo = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       languageCode = Value(languageCode),
       lyricText = Value(lyricText);
  static Insertable<ContributionOutboxData> custom({
    Expression<String>? id,
    Expression<String>? mezmurId,
    Expression<String>? title,
    Expression<String>? languageCode,
    Expression<String>? lyricText,
    Expression<String>? sourceInfo,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mezmurId != null) 'mezmur_id': mezmurId,
      if (title != null) 'title': title,
      if (languageCode != null) 'language_code': languageCode,
      if (lyricText != null) 'lyric_text': lyricText,
      if (sourceInfo != null) 'source_info': sourceInfo,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContributionOutboxCompanion copyWith({
    Value<String>? id,
    Value<String?>? mezmurId,
    Value<String>? title,
    Value<String>? languageCode,
    Value<String>? lyricText,
    Value<String?>? sourceInfo,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ContributionOutboxCompanion(
      id: id ?? this.id,
      mezmurId: mezmurId ?? this.mezmurId,
      title: title ?? this.title,
      languageCode: languageCode ?? this.languageCode,
      lyricText: lyricText ?? this.lyricText,
      sourceInfo: sourceInfo ?? this.sourceInfo,
      status: status ?? this.status,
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
    if (mezmurId.present) {
      map['mezmur_id'] = Variable<String>(mezmurId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (lyricText.present) {
      map['lyric_text'] = Variable<String>(lyricText.value);
    }
    if (sourceInfo.present) {
      map['source_info'] = Variable<String>(sourceInfo.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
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
    return (StringBuffer('ContributionOutboxCompanion(')
          ..write('id: $id, ')
          ..write('mezmurId: $mezmurId, ')
          ..write('title: $title, ')
          ..write('languageCode: $languageCode, ')
          ..write('lyricText: $lyricText, ')
          ..write('sourceInfo: $sourceInfo, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LanguagesTable languages = $LanguagesTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $ArtistsTable artists = $ArtistsTable(this);
  late final $AlbumsTable albums = $AlbumsTable(this);
  late final $MezmursTable mezmurs = $MezmursTable(this);
  late final $MezmurArtistsTable mezmurArtists = $MezmurArtistsTable(this);
  late final $MezmurRenditionsTable mezmurRenditions = $MezmurRenditionsTable(
    this,
  );
  late final $LyricSectionsTable lyricSections = $LyricSectionsTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $PlaylistsTable playlists = $PlaylistsTable(this);
  late final $PlaylistItemsTable playlistItems = $PlaylistItemsTable(this);
  late final $ReadingHistoryTable readingHistory = $ReadingHistoryTable(this);
  late final $SyncStateTable syncState = $SyncStateTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $ContributionOutboxTable contributionOutbox =
      $ContributionOutboxTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    languages,
    categories,
    artists,
    albums,
    mezmurs,
    mezmurArtists,
    mezmurRenditions,
    lyricSections,
    favorites,
    playlists,
    playlistItems,
    readingHistory,
    syncState,
    appSettings,
    contributionOutbox,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'mezmurs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('mezmur_artists', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'mezmurs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('mezmur_renditions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'mezmur_renditions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('lyric_sections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'playlists',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('playlist_items', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$LanguagesTableCreateCompanionBuilder =
    LanguagesCompanion Function({
      required String id,
      required String code,
      required String name,
      required String nativeName,
      Value<String> scriptType,
      Value<bool> isRtl,
      Value<int> displayOrder,
      Value<int> rowid,
    });
typedef $$LanguagesTableUpdateCompanionBuilder =
    LanguagesCompanion Function({
      Value<String> id,
      Value<String> code,
      Value<String> name,
      Value<String> nativeName,
      Value<String> scriptType,
      Value<bool> isRtl,
      Value<int> displayOrder,
      Value<int> rowid,
    });

class $$LanguagesTableFilterComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableFilterComposer({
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

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scriptType => $composableBuilder(
    column: $table.scriptType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRtl => $composableBuilder(
    column: $table.isRtl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LanguagesTableOrderingComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableOrderingComposer({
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

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scriptType => $composableBuilder(
    column: $table.scriptType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRtl => $composableBuilder(
    column: $table.isRtl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LanguagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scriptType => $composableBuilder(
    column: $table.scriptType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRtl =>
      $composableBuilder(column: $table.isRtl, builder: (column) => column);

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );
}

class $$LanguagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LanguagesTable,
          Language,
          $$LanguagesTableFilterComposer,
          $$LanguagesTableOrderingComposer,
          $$LanguagesTableAnnotationComposer,
          $$LanguagesTableCreateCompanionBuilder,
          $$LanguagesTableUpdateCompanionBuilder,
          (Language, BaseReferences<_$AppDatabase, $LanguagesTable, Language>),
          Language,
          PrefetchHooks Function()
        > {
  $$LanguagesTableTableManager(_$AppDatabase db, $LanguagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LanguagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LanguagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LanguagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> nativeName = const Value.absent(),
                Value<String> scriptType = const Value.absent(),
                Value<bool> isRtl = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LanguagesCompanion(
                id: id,
                code: code,
                name: name,
                nativeName: nativeName,
                scriptType: scriptType,
                isRtl: isRtl,
                displayOrder: displayOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String name,
                required String nativeName,
                Value<String> scriptType = const Value.absent(),
                Value<bool> isRtl = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LanguagesCompanion.insert(
                id: id,
                code: code,
                name: name,
                nativeName: nativeName,
                scriptType: scriptType,
                isRtl: isRtl,
                displayOrder: displayOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LanguagesTable, Language>(table),
                  BaseReferences<_$AppDatabase, $LanguagesTable, Language>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LanguagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LanguagesTable,
      Language,
      $$LanguagesTableFilterComposer,
      $$LanguagesTableOrderingComposer,
      $$LanguagesTableAnnotationComposer,
      $$LanguagesTableCreateCompanionBuilder,
      $$LanguagesTableUpdateCompanionBuilder,
      (Language, BaseReferences<_$AppDatabase, $LanguagesTable, Language>),
      Language,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      required String id,
      required String slug,
      required String name,
      required String nativeName,
      Value<String?> description,
      Value<String?> parentId,
      Value<int> displayOrder,
      Value<int> rowid,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<String> id,
      Value<String> slug,
      Value<String> name,
      Value<String> nativeName,
      Value<String?> description,
      Value<String?> parentId,
      Value<int> displayOrder,
      Value<int> rowid,
    });

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
          Category,
          PrefetchHooks Function()
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> nativeName = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                slug: slug,
                name: name,
                nativeName: nativeName,
                description: description,
                parentId: parentId,
                displayOrder: displayOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slug,
                required String name,
                required String nativeName,
                Value<String?> description = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                slug: slug,
                name: name,
                nativeName: nativeName,
                description: description,
                parentId: parentId,
                displayOrder: displayOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, Category>(table),
                  BaseReferences<_$AppDatabase, $CategoriesTable, Category>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
      Category,
      PrefetchHooks Function()
    >;
typedef $$ArtistsTableCreateCompanionBuilder =
    ArtistsCompanion Function({
      required String id,
      required String name,
      Value<String?> nativeName,
      Value<String?> biography,
      Value<int> rowid,
    });
typedef $$ArtistsTableUpdateCompanionBuilder =
    ArtistsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> nativeName,
      Value<String?> biography,
      Value<int> rowid,
    });

class $$ArtistsTableFilterComposer
    extends Composer<_$AppDatabase, $ArtistsTable> {
  $$ArtistsTableFilterComposer({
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

  ColumnFilters<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biography => $composableBuilder(
    column: $table.biography,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArtistsTableOrderingComposer
    extends Composer<_$AppDatabase, $ArtistsTable> {
  $$ArtistsTableOrderingComposer({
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

  ColumnOrderings<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biography => $composableBuilder(
    column: $table.biography,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArtistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArtistsTable> {
  $$ArtistsTableAnnotationComposer({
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

  GeneratedColumn<String> get nativeName => $composableBuilder(
    column: $table.nativeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get biography =>
      $composableBuilder(column: $table.biography, builder: (column) => column);
}

class $$ArtistsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ArtistsTable,
          Artist,
          $$ArtistsTableFilterComposer,
          $$ArtistsTableOrderingComposer,
          $$ArtistsTableAnnotationComposer,
          $$ArtistsTableCreateCompanionBuilder,
          $$ArtistsTableUpdateCompanionBuilder,
          (Artist, BaseReferences<_$AppDatabase, $ArtistsTable, Artist>),
          Artist,
          PrefetchHooks Function()
        > {
  $$ArtistsTableTableManager(_$AppDatabase db, $ArtistsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArtistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArtistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArtistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> nativeName = const Value.absent(),
                Value<String?> biography = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ArtistsCompanion(
                id: id,
                name: name,
                nativeName: nativeName,
                biography: biography,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> nativeName = const Value.absent(),
                Value<String?> biography = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ArtistsCompanion.insert(
                id: id,
                name: name,
                nativeName: nativeName,
                biography: biography,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ArtistsTable, Artist>(table),
                  BaseReferences<_$AppDatabase, $ArtistsTable, Artist>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ArtistsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ArtistsTable,
      Artist,
      $$ArtistsTableFilterComposer,
      $$ArtistsTableOrderingComposer,
      $$ArtistsTableAnnotationComposer,
      $$ArtistsTableCreateCompanionBuilder,
      $$ArtistsTableUpdateCompanionBuilder,
      (Artist, BaseReferences<_$AppDatabase, $ArtistsTable, Artist>),
      Artist,
      PrefetchHooks Function()
    >;
typedef $$AlbumsTableCreateCompanionBuilder =
    AlbumsCompanion Function({
      required String id,
      required String title,
      Value<String?> description,
      Value<String?> coverImageUrl,
      Value<int?> releaseYear,
      Value<String?> artistId,
      Value<String?> artistName,
      Value<int> rowid,
    });
typedef $$AlbumsTableUpdateCompanionBuilder =
    AlbumsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String?> description,
      Value<String?> coverImageUrl,
      Value<int?> releaseYear,
      Value<String?> artistId,
      Value<String?> artistName,
      Value<int> rowid,
    });

class $$AlbumsTableFilterComposer
    extends Composer<_$AppDatabase, $AlbumsTable> {
  $$AlbumsTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get releaseYear => $composableBuilder(
    column: $table.releaseYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artistId => $composableBuilder(
    column: $table.artistId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlbumsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlbumsTable> {
  $$AlbumsTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get releaseYear => $composableBuilder(
    column: $table.releaseYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artistId => $composableBuilder(
    column: $table.artistId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlbumsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlbumsTable> {
  $$AlbumsTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverImageUrl => $composableBuilder(
    column: $table.coverImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get releaseYear => $composableBuilder(
    column: $table.releaseYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get artistId =>
      $composableBuilder(column: $table.artistId, builder: (column) => column);

  GeneratedColumn<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => column,
  );
}

class $$AlbumsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlbumsTable,
          Album,
          $$AlbumsTableFilterComposer,
          $$AlbumsTableOrderingComposer,
          $$AlbumsTableAnnotationComposer,
          $$AlbumsTableCreateCompanionBuilder,
          $$AlbumsTableUpdateCompanionBuilder,
          (Album, BaseReferences<_$AppDatabase, $AlbumsTable, Album>),
          Album,
          PrefetchHooks Function()
        > {
  $$AlbumsTableTableManager(_$AppDatabase db, $AlbumsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlbumsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlbumsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlbumsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> coverImageUrl = const Value.absent(),
                Value<int?> releaseYear = const Value.absent(),
                Value<String?> artistId = const Value.absent(),
                Value<String?> artistName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlbumsCompanion(
                id: id,
                title: title,
                description: description,
                coverImageUrl: coverImageUrl,
                releaseYear: releaseYear,
                artistId: artistId,
                artistName: artistName,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> description = const Value.absent(),
                Value<String?> coverImageUrl = const Value.absent(),
                Value<int?> releaseYear = const Value.absent(),
                Value<String?> artistId = const Value.absent(),
                Value<String?> artistName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlbumsCompanion.insert(
                id: id,
                title: title,
                description: description,
                coverImageUrl: coverImageUrl,
                releaseYear: releaseYear,
                artistId: artistId,
                artistName: artistName,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlbumsTable, Album>(table),
                  BaseReferences<_$AppDatabase, $AlbumsTable, Album>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlbumsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlbumsTable,
      Album,
      $$AlbumsTableFilterComposer,
      $$AlbumsTableOrderingComposer,
      $$AlbumsTableAnnotationComposer,
      $$AlbumsTableCreateCompanionBuilder,
      $$AlbumsTableUpdateCompanionBuilder,
      (Album, BaseReferences<_$AppDatabase, $AlbumsTable, Album>),
      Album,
      PrefetchHooks Function()
    >;
typedef $$MezmursTableCreateCompanionBuilder =
    MezmursCompanion Function({
      required String id,
      required String slug,
      required String primaryTitle,
      Value<String?> alternativeTitle,
      Value<String?> description,
      Value<String?> categoryId,
      Value<String?> albumId,
      Value<int> currentVersion,
      Value<String?> revisionId,
      Value<String?> sourceAttribution,
      Value<String?> copyrightNote,
      Value<bool> canCopyShare,
      Value<bool> isFeatured,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$MezmursTableUpdateCompanionBuilder =
    MezmursCompanion Function({
      Value<String> id,
      Value<String> slug,
      Value<String> primaryTitle,
      Value<String?> alternativeTitle,
      Value<String?> description,
      Value<String?> categoryId,
      Value<String?> albumId,
      Value<int> currentVersion,
      Value<String?> revisionId,
      Value<String?> sourceAttribution,
      Value<String?> copyrightNote,
      Value<bool> canCopyShare,
      Value<bool> isFeatured,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$MezmursTableReferences
    extends BaseReferences<_$AppDatabase, $MezmursTable, Mezmur> {
  $$MezmursTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MezmurArtistsTable, List<MezmurArtist>>
  _mezmurArtistsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mezmurArtists,
    aliasName: 'mezmurs__id__mezmur_artists__mezmur_id',
  );

  $$MezmurArtistsTableProcessedTableManager get mezmurArtistsRefs {
    final manager = $$MezmurArtistsTableTableManager(
      $_db,
      $_db.mezmurArtists,
    ).filter((f) => f.mezmurId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mezmurArtistsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MezmurRenditionsTable, List<MezmurRendition>>
  _mezmurRenditionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mezmurRenditions,
    aliasName: 'mezmurs__id__mezmur_renditions__mezmur_id',
  );

  $$MezmurRenditionsTableProcessedTableManager get mezmurRenditionsRefs {
    final manager = $$MezmurRenditionsTableTableManager(
      $_db,
      $_db.mezmurRenditions,
    ).filter((f) => f.mezmurId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mezmurRenditionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MezmursTableFilterComposer
    extends Composer<_$AppDatabase, $MezmursTable> {
  $$MezmursTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryTitle => $composableBuilder(
    column: $table.primaryTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alternativeTitle => $composableBuilder(
    column: $table.alternativeTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get albumId => $composableBuilder(
    column: $table.albumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentVersion => $composableBuilder(
    column: $table.currentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceAttribution => $composableBuilder(
    column: $table.sourceAttribution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copyrightNote => $composableBuilder(
    column: $table.copyrightNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get canCopyShare => $composableBuilder(
    column: $table.canCopyShare,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mezmurArtistsRefs(
    Expression<bool> Function($$MezmurArtistsTableFilterComposer f) f,
  ) {
    final $$MezmurArtistsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mezmurArtists,
      getReferencedColumn: (t) => t.mezmurId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmurArtistsTableFilterComposer(
            $db: $db,
            $table: $db.mezmurArtists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mezmurRenditionsRefs(
    Expression<bool> Function($$MezmurRenditionsTableFilterComposer f) f,
  ) {
    final $$MezmurRenditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mezmurRenditions,
      getReferencedColumn: (t) => t.mezmurId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmurRenditionsTableFilterComposer(
            $db: $db,
            $table: $db.mezmurRenditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MezmursTableOrderingComposer
    extends Composer<_$AppDatabase, $MezmursTable> {
  $$MezmursTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryTitle => $composableBuilder(
    column: $table.primaryTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alternativeTitle => $composableBuilder(
    column: $table.alternativeTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get albumId => $composableBuilder(
    column: $table.albumId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentVersion => $composableBuilder(
    column: $table.currentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceAttribution => $composableBuilder(
    column: $table.sourceAttribution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copyrightNote => $composableBuilder(
    column: $table.copyrightNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get canCopyShare => $composableBuilder(
    column: $table.canCopyShare,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MezmursTableAnnotationComposer
    extends Composer<_$AppDatabase, $MezmursTable> {
  $$MezmursTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get primaryTitle => $composableBuilder(
    column: $table.primaryTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alternativeTitle => $composableBuilder(
    column: $table.alternativeTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get albumId =>
      $composableBuilder(column: $table.albumId, builder: (column) => column);

  GeneratedColumn<int> get currentVersion => $composableBuilder(
    column: $table.currentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceAttribution => $composableBuilder(
    column: $table.sourceAttribution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get copyrightNote => $composableBuilder(
    column: $table.copyrightNote,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get canCopyShare => $composableBuilder(
    column: $table.canCopyShare,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> mezmurArtistsRefs<T extends Object>(
    Expression<T> Function($$MezmurArtistsTableAnnotationComposer a) f,
  ) {
    final $$MezmurArtistsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mezmurArtists,
      getReferencedColumn: (t) => t.mezmurId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmurArtistsTableAnnotationComposer(
            $db: $db,
            $table: $db.mezmurArtists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mezmurRenditionsRefs<T extends Object>(
    Expression<T> Function($$MezmurRenditionsTableAnnotationComposer a) f,
  ) {
    final $$MezmurRenditionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mezmurRenditions,
      getReferencedColumn: (t) => t.mezmurId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmurRenditionsTableAnnotationComposer(
            $db: $db,
            $table: $db.mezmurRenditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MezmursTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MezmursTable,
          Mezmur,
          $$MezmursTableFilterComposer,
          $$MezmursTableOrderingComposer,
          $$MezmursTableAnnotationComposer,
          $$MezmursTableCreateCompanionBuilder,
          $$MezmursTableUpdateCompanionBuilder,
          (Mezmur, $$MezmursTableReferences),
          Mezmur,
          PrefetchHooks Function({
            bool mezmurArtistsRefs,
            bool mezmurRenditionsRefs,
          })
        > {
  $$MezmursTableTableManager(_$AppDatabase db, $MezmursTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MezmursTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MezmursTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MezmursTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> primaryTitle = const Value.absent(),
                Value<String?> alternativeTitle = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String?> albumId = const Value.absent(),
                Value<int> currentVersion = const Value.absent(),
                Value<String?> revisionId = const Value.absent(),
                Value<String?> sourceAttribution = const Value.absent(),
                Value<String?> copyrightNote = const Value.absent(),
                Value<bool> canCopyShare = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MezmursCompanion(
                id: id,
                slug: slug,
                primaryTitle: primaryTitle,
                alternativeTitle: alternativeTitle,
                description: description,
                categoryId: categoryId,
                albumId: albumId,
                currentVersion: currentVersion,
                revisionId: revisionId,
                sourceAttribution: sourceAttribution,
                copyrightNote: copyrightNote,
                canCopyShare: canCopyShare,
                isFeatured: isFeatured,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slug,
                required String primaryTitle,
                Value<String?> alternativeTitle = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String?> albumId = const Value.absent(),
                Value<int> currentVersion = const Value.absent(),
                Value<String?> revisionId = const Value.absent(),
                Value<String?> sourceAttribution = const Value.absent(),
                Value<String?> copyrightNote = const Value.absent(),
                Value<bool> canCopyShare = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MezmursCompanion.insert(
                id: id,
                slug: slug,
                primaryTitle: primaryTitle,
                alternativeTitle: alternativeTitle,
                description: description,
                categoryId: categoryId,
                albumId: albumId,
                currentVersion: currentVersion,
                revisionId: revisionId,
                sourceAttribution: sourceAttribution,
                copyrightNote: copyrightNote,
                canCopyShare: canCopyShare,
                isFeatured: isFeatured,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MezmursTable, Mezmur>(table),
                  $$MezmursTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({mezmurArtistsRefs = false, mezmurRenditionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mezmurArtistsRefs) db.mezmurArtists,
                    if (mezmurRenditionsRefs) db.mezmurRenditions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mezmurArtistsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mezmur,
                          $MezmursTable,
                          MezmurArtist,
                          $MezmurArtistsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MezmursTableReferences
                              ._mezmurArtistsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MezmursTableReferences(
                                db,
                                table,
                                p0,
                              ).mezmurArtistsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mezmur_id',
                          typedResults: items,
                        ),
                      if (mezmurRenditionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mezmur,
                          $MezmursTable,
                          MezmurRendition,
                          $MezmurRenditionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MezmursTableReferences
                              ._mezmurRenditionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MezmursTableReferences(
                                db,
                                table,
                                p0,
                              ).mezmurRenditionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mezmur_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MezmursTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MezmursTable,
      Mezmur,
      $$MezmursTableFilterComposer,
      $$MezmursTableOrderingComposer,
      $$MezmursTableAnnotationComposer,
      $$MezmursTableCreateCompanionBuilder,
      $$MezmursTableUpdateCompanionBuilder,
      (Mezmur, $$MezmursTableReferences),
      Mezmur,
      PrefetchHooks Function({
        bool mezmurArtistsRefs,
        bool mezmurRenditionsRefs,
      })
    >;
typedef $$MezmurArtistsTableCreateCompanionBuilder =
    MezmurArtistsCompanion Function({
      required String mezmurId,
      required String artistId,
      required String artistName,
      Value<String?> artistNativeName,
      Value<String> roleLabel,
      Value<int> rowid,
    });
typedef $$MezmurArtistsTableUpdateCompanionBuilder =
    MezmurArtistsCompanion Function({
      Value<String> mezmurId,
      Value<String> artistId,
      Value<String> artistName,
      Value<String?> artistNativeName,
      Value<String> roleLabel,
      Value<int> rowid,
    });

final class $$MezmurArtistsTableReferences
    extends BaseReferences<_$AppDatabase, $MezmurArtistsTable, MezmurArtist> {
  $$MezmurArtistsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MezmursTable _mezmurIdTable(_$AppDatabase db) =>
      db.mezmurs.createAlias('mezmur_artists__mezmur_id__mezmurs__id');

  $$MezmursTableProcessedTableManager get mezmurId {
    final $_column = $_itemColumn<String>('mezmur_id')!;

    final manager = $$MezmursTableTableManager(
      $_db,
      $_db.mezmurs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mezmurIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MezmurArtistsTableFilterComposer
    extends Composer<_$AppDatabase, $MezmurArtistsTable> {
  $$MezmurArtistsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get artistId => $composableBuilder(
    column: $table.artistId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artistNativeName => $composableBuilder(
    column: $table.artistNativeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roleLabel => $composableBuilder(
    column: $table.roleLabel,
    builder: (column) => ColumnFilters(column),
  );

  $$MezmursTableFilterComposer get mezmurId {
    final $$MezmursTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mezmurId,
      referencedTable: $db.mezmurs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmursTableFilterComposer(
            $db: $db,
            $table: $db.mezmurs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MezmurArtistsTableOrderingComposer
    extends Composer<_$AppDatabase, $MezmurArtistsTable> {
  $$MezmurArtistsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get artistId => $composableBuilder(
    column: $table.artistId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artistNativeName => $composableBuilder(
    column: $table.artistNativeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roleLabel => $composableBuilder(
    column: $table.roleLabel,
    builder: (column) => ColumnOrderings(column),
  );

  $$MezmursTableOrderingComposer get mezmurId {
    final $$MezmursTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mezmurId,
      referencedTable: $db.mezmurs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmursTableOrderingComposer(
            $db: $db,
            $table: $db.mezmurs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MezmurArtistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MezmurArtistsTable> {
  $$MezmurArtistsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get artistId =>
      $composableBuilder(column: $table.artistId, builder: (column) => column);

  GeneratedColumn<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get artistNativeName => $composableBuilder(
    column: $table.artistNativeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roleLabel =>
      $composableBuilder(column: $table.roleLabel, builder: (column) => column);

  $$MezmursTableAnnotationComposer get mezmurId {
    final $$MezmursTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mezmurId,
      referencedTable: $db.mezmurs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmursTableAnnotationComposer(
            $db: $db,
            $table: $db.mezmurs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MezmurArtistsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MezmurArtistsTable,
          MezmurArtist,
          $$MezmurArtistsTableFilterComposer,
          $$MezmurArtistsTableOrderingComposer,
          $$MezmurArtistsTableAnnotationComposer,
          $$MezmurArtistsTableCreateCompanionBuilder,
          $$MezmurArtistsTableUpdateCompanionBuilder,
          (MezmurArtist, $$MezmurArtistsTableReferences),
          MezmurArtist,
          PrefetchHooks Function({bool mezmurId})
        > {
  $$MezmurArtistsTableTableManager(_$AppDatabase db, $MezmurArtistsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MezmurArtistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MezmurArtistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MezmurArtistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> mezmurId = const Value.absent(),
                Value<String> artistId = const Value.absent(),
                Value<String> artistName = const Value.absent(),
                Value<String?> artistNativeName = const Value.absent(),
                Value<String> roleLabel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MezmurArtistsCompanion(
                mezmurId: mezmurId,
                artistId: artistId,
                artistName: artistName,
                artistNativeName: artistNativeName,
                roleLabel: roleLabel,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String mezmurId,
                required String artistId,
                required String artistName,
                Value<String?> artistNativeName = const Value.absent(),
                Value<String> roleLabel = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MezmurArtistsCompanion.insert(
                mezmurId: mezmurId,
                artistId: artistId,
                artistName: artistName,
                artistNativeName: artistNativeName,
                roleLabel: roleLabel,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MezmurArtistsTable, MezmurArtist>(table),
                  $$MezmurArtistsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mezmurId = false}) {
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
                    if (mezmurId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.mezmurId,
                                referencedTable: $$MezmurArtistsTableReferences
                                    ._mezmurIdTable(db),
                                referencedColumn: $$MezmurArtistsTableReferences
                                    ._mezmurIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$MezmurArtistsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MezmurArtistsTable,
      MezmurArtist,
      $$MezmurArtistsTableFilterComposer,
      $$MezmurArtistsTableOrderingComposer,
      $$MezmurArtistsTableAnnotationComposer,
      $$MezmurArtistsTableCreateCompanionBuilder,
      $$MezmurArtistsTableUpdateCompanionBuilder,
      (MezmurArtist, $$MezmurArtistsTableReferences),
      MezmurArtist,
      PrefetchHooks Function({bool mezmurId})
    >;
typedef $$MezmurRenditionsTableCreateCompanionBuilder =
    MezmurRenditionsCompanion Function({
      required String id,
      required String mezmurId,
      required String languageCode,
      required String languageName,
      required String languageNativeName,
      Value<String> renditionType,
      required String title,
      Value<String?> subtitle,
      Value<int> publicationVersion,
      Value<bool> isVerified,
      Value<int> rowid,
    });
typedef $$MezmurRenditionsTableUpdateCompanionBuilder =
    MezmurRenditionsCompanion Function({
      Value<String> id,
      Value<String> mezmurId,
      Value<String> languageCode,
      Value<String> languageName,
      Value<String> languageNativeName,
      Value<String> renditionType,
      Value<String> title,
      Value<String?> subtitle,
      Value<int> publicationVersion,
      Value<bool> isVerified,
      Value<int> rowid,
    });

final class $$MezmurRenditionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $MezmurRenditionsTable, MezmurRendition> {
  $$MezmurRenditionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MezmursTable _mezmurIdTable(_$AppDatabase db) =>
      db.mezmurs.createAlias('mezmur_renditions__mezmur_id__mezmurs__id');

  $$MezmursTableProcessedTableManager get mezmurId {
    final $_column = $_itemColumn<String>('mezmur_id')!;

    final manager = $$MezmursTableTableManager(
      $_db,
      $_db.mezmurs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mezmurIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$LyricSectionsTable, List<LyricSection>>
  _lyricSectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lyricSections,
    aliasName: 'mezmur_renditions__id__lyric_sections__rendition_id',
  );

  $$LyricSectionsTableProcessedTableManager get lyricSectionsRefs {
    final manager = $$LyricSectionsTableTableManager(
      $_db,
      $_db.lyricSections,
    ).filter((f) => f.renditionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lyricSectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MezmurRenditionsTableFilterComposer
    extends Composer<_$AppDatabase, $MezmurRenditionsTable> {
  $$MezmurRenditionsTableFilterComposer({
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

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageName => $composableBuilder(
    column: $table.languageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageNativeName => $composableBuilder(
    column: $table.languageNativeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get renditionType => $composableBuilder(
    column: $table.renditionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get publicationVersion => $composableBuilder(
    column: $table.publicationVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnFilters(column),
  );

  $$MezmursTableFilterComposer get mezmurId {
    final $$MezmursTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mezmurId,
      referencedTable: $db.mezmurs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmursTableFilterComposer(
            $db: $db,
            $table: $db.mezmurs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> lyricSectionsRefs(
    Expression<bool> Function($$LyricSectionsTableFilterComposer f) f,
  ) {
    final $$LyricSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lyricSections,
      getReferencedColumn: (t) => t.renditionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LyricSectionsTableFilterComposer(
            $db: $db,
            $table: $db.lyricSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MezmurRenditionsTableOrderingComposer
    extends Composer<_$AppDatabase, $MezmurRenditionsTable> {
  $$MezmurRenditionsTableOrderingComposer({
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

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageName => $composableBuilder(
    column: $table.languageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageNativeName => $composableBuilder(
    column: $table.languageNativeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get renditionType => $composableBuilder(
    column: $table.renditionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get publicationVersion => $composableBuilder(
    column: $table.publicationVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnOrderings(column),
  );

  $$MezmursTableOrderingComposer get mezmurId {
    final $$MezmursTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mezmurId,
      referencedTable: $db.mezmurs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmursTableOrderingComposer(
            $db: $db,
            $table: $db.mezmurs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MezmurRenditionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MezmurRenditionsTable> {
  $$MezmurRenditionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageName => $composableBuilder(
    column: $table.languageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageNativeName => $composableBuilder(
    column: $table.languageNativeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get renditionType => $composableBuilder(
    column: $table.renditionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get subtitle =>
      $composableBuilder(column: $table.subtitle, builder: (column) => column);

  GeneratedColumn<int> get publicationVersion => $composableBuilder(
    column: $table.publicationVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => column,
  );

  $$MezmursTableAnnotationComposer get mezmurId {
    final $$MezmursTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mezmurId,
      referencedTable: $db.mezmurs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmursTableAnnotationComposer(
            $db: $db,
            $table: $db.mezmurs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> lyricSectionsRefs<T extends Object>(
    Expression<T> Function($$LyricSectionsTableAnnotationComposer a) f,
  ) {
    final $$LyricSectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lyricSections,
      getReferencedColumn: (t) => t.renditionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LyricSectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.lyricSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MezmurRenditionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MezmurRenditionsTable,
          MezmurRendition,
          $$MezmurRenditionsTableFilterComposer,
          $$MezmurRenditionsTableOrderingComposer,
          $$MezmurRenditionsTableAnnotationComposer,
          $$MezmurRenditionsTableCreateCompanionBuilder,
          $$MezmurRenditionsTableUpdateCompanionBuilder,
          (MezmurRendition, $$MezmurRenditionsTableReferences),
          MezmurRendition,
          PrefetchHooks Function({bool mezmurId, bool lyricSectionsRefs})
        > {
  $$MezmurRenditionsTableTableManager(
    _$AppDatabase db,
    $MezmurRenditionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MezmurRenditionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MezmurRenditionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MezmurRenditionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mezmurId = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String> languageName = const Value.absent(),
                Value<String> languageNativeName = const Value.absent(),
                Value<String> renditionType = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> subtitle = const Value.absent(),
                Value<int> publicationVersion = const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MezmurRenditionsCompanion(
                id: id,
                mezmurId: mezmurId,
                languageCode: languageCode,
                languageName: languageName,
                languageNativeName: languageNativeName,
                renditionType: renditionType,
                title: title,
                subtitle: subtitle,
                publicationVersion: publicationVersion,
                isVerified: isVerified,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mezmurId,
                required String languageCode,
                required String languageName,
                required String languageNativeName,
                Value<String> renditionType = const Value.absent(),
                required String title,
                Value<String?> subtitle = const Value.absent(),
                Value<int> publicationVersion = const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MezmurRenditionsCompanion.insert(
                id: id,
                mezmurId: mezmurId,
                languageCode: languageCode,
                languageName: languageName,
                languageNativeName: languageNativeName,
                renditionType: renditionType,
                title: title,
                subtitle: subtitle,
                publicationVersion: publicationVersion,
                isVerified: isVerified,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MezmurRenditionsTable, MezmurRendition>(table),
                  $$MezmurRenditionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({mezmurId = false, lyricSectionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (lyricSectionsRefs) db.lyricSections,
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
                        if (mezmurId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.mezmurId,
                                    referencedTable:
                                        $$MezmurRenditionsTableReferences
                                            ._mezmurIdTable(db),
                                    referencedColumn:
                                        $$MezmurRenditionsTableReferences
                                            ._mezmurIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (lyricSectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          MezmurRendition,
                          $MezmurRenditionsTable,
                          LyricSection,
                          $LyricSectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MezmurRenditionsTableReferences
                              ._lyricSectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MezmurRenditionsTableReferences(
                                db,
                                table,
                                p0,
                              ).lyricSectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'rendition_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MezmurRenditionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MezmurRenditionsTable,
      MezmurRendition,
      $$MezmurRenditionsTableFilterComposer,
      $$MezmurRenditionsTableOrderingComposer,
      $$MezmurRenditionsTableAnnotationComposer,
      $$MezmurRenditionsTableCreateCompanionBuilder,
      $$MezmurRenditionsTableUpdateCompanionBuilder,
      (MezmurRendition, $$MezmurRenditionsTableReferences),
      MezmurRendition,
      PrefetchHooks Function({bool mezmurId, bool lyricSectionsRefs})
    >;
typedef $$LyricSectionsTableCreateCompanionBuilder =
    LyricSectionsCompanion Function({
      required String id,
      required String renditionId,
      required int sectionNumber,
      Value<String> sectionType,
      required String textContent,
      required int displayOrder,
      Value<int> rowid,
    });
typedef $$LyricSectionsTableUpdateCompanionBuilder =
    LyricSectionsCompanion Function({
      Value<String> id,
      Value<String> renditionId,
      Value<int> sectionNumber,
      Value<String> sectionType,
      Value<String> textContent,
      Value<int> displayOrder,
      Value<int> rowid,
    });

final class $$LyricSectionsTableReferences
    extends BaseReferences<_$AppDatabase, $LyricSectionsTable, LyricSection> {
  $$LyricSectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MezmurRenditionsTable _renditionIdTable(_$AppDatabase db) => db
      .mezmurRenditions
      .createAlias('lyric_sections__rendition_id__mezmur_renditions__id');

  $$MezmurRenditionsTableProcessedTableManager get renditionId {
    final $_column = $_itemColumn<String>('rendition_id')!;

    final manager = $$MezmurRenditionsTableTableManager(
      $_db,
      $_db.mezmurRenditions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_renditionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LyricSectionsTableFilterComposer
    extends Composer<_$AppDatabase, $LyricSectionsTable> {
  $$LyricSectionsTableFilterComposer({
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

  ColumnFilters<int> get sectionNumber => $composableBuilder(
    column: $table.sectionNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sectionType => $composableBuilder(
    column: $table.sectionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$MezmurRenditionsTableFilterComposer get renditionId {
    final $$MezmurRenditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.renditionId,
      referencedTable: $db.mezmurRenditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmurRenditionsTableFilterComposer(
            $db: $db,
            $table: $db.mezmurRenditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LyricSectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $LyricSectionsTable> {
  $$LyricSectionsTableOrderingComposer({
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

  ColumnOrderings<int> get sectionNumber => $composableBuilder(
    column: $table.sectionNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sectionType => $composableBuilder(
    column: $table.sectionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$MezmurRenditionsTableOrderingComposer get renditionId {
    final $$MezmurRenditionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.renditionId,
      referencedTable: $db.mezmurRenditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmurRenditionsTableOrderingComposer(
            $db: $db,
            $table: $db.mezmurRenditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LyricSectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LyricSectionsTable> {
  $$LyricSectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sectionNumber => $composableBuilder(
    column: $table.sectionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sectionType => $composableBuilder(
    column: $table.sectionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );

  $$MezmurRenditionsTableAnnotationComposer get renditionId {
    final $$MezmurRenditionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.renditionId,
      referencedTable: $db.mezmurRenditions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MezmurRenditionsTableAnnotationComposer(
            $db: $db,
            $table: $db.mezmurRenditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LyricSectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LyricSectionsTable,
          LyricSection,
          $$LyricSectionsTableFilterComposer,
          $$LyricSectionsTableOrderingComposer,
          $$LyricSectionsTableAnnotationComposer,
          $$LyricSectionsTableCreateCompanionBuilder,
          $$LyricSectionsTableUpdateCompanionBuilder,
          (LyricSection, $$LyricSectionsTableReferences),
          LyricSection,
          PrefetchHooks Function({bool renditionId})
        > {
  $$LyricSectionsTableTableManager(_$AppDatabase db, $LyricSectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LyricSectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LyricSectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LyricSectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> renditionId = const Value.absent(),
                Value<int> sectionNumber = const Value.absent(),
                Value<String> sectionType = const Value.absent(),
                Value<String> textContent = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LyricSectionsCompanion(
                id: id,
                renditionId: renditionId,
                sectionNumber: sectionNumber,
                sectionType: sectionType,
                textContent: textContent,
                displayOrder: displayOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String renditionId,
                required int sectionNumber,
                Value<String> sectionType = const Value.absent(),
                required String textContent,
                required int displayOrder,
                Value<int> rowid = const Value.absent(),
              }) => LyricSectionsCompanion.insert(
                id: id,
                renditionId: renditionId,
                sectionNumber: sectionNumber,
                sectionType: sectionType,
                textContent: textContent,
                displayOrder: displayOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LyricSectionsTable, LyricSection>(table),
                  $$LyricSectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({renditionId = false}) {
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
                    if (renditionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.renditionId,
                                referencedTable: $$LyricSectionsTableReferences
                                    ._renditionIdTable(db),
                                referencedColumn: $$LyricSectionsTableReferences
                                    ._renditionIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$LyricSectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LyricSectionsTable,
      LyricSection,
      $$LyricSectionsTableFilterComposer,
      $$LyricSectionsTableOrderingComposer,
      $$LyricSectionsTableAnnotationComposer,
      $$LyricSectionsTableCreateCompanionBuilder,
      $$LyricSectionsTableUpdateCompanionBuilder,
      (LyricSection, $$LyricSectionsTableReferences),
      LyricSection,
      PrefetchHooks Function({bool renditionId})
    >;
typedef $$FavoritesTableCreateCompanionBuilder =
    FavoritesCompanion Function({
      required String mezmurId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$FavoritesTableUpdateCompanionBuilder =
    FavoritesCompanion Function({
      Value<String> mezmurId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get mezmurId =>
      $composableBuilder(column: $table.mezmurId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
          Favorite,
          PrefetchHooks Function()
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> mezmurId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion(
                mezmurId: mezmurId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String mezmurId,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion.insert(
                mezmurId: mezmurId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoritesTable, Favorite>(table),
                  BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
      Favorite,
      PrefetchHooks Function()
    >;
typedef $$PlaylistsTableCreateCompanionBuilder =
    PlaylistsCompanion Function({
      required String id,
      required String name,
      Value<String?> description,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$PlaylistsTableUpdateCompanionBuilder =
    PlaylistsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> description,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PlaylistsTableReferences
    extends BaseReferences<_$AppDatabase, $PlaylistsTable, Playlist> {
  $$PlaylistsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PlaylistItemsTable, List<PlaylistItem>>
  _playlistItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.playlistItems,
    aliasName: 'playlists__id__playlist_items__playlist_id',
  );

  $$PlaylistItemsTableProcessedTableManager get playlistItemsRefs {
    final manager = $$PlaylistItemsTableTableManager(
      $_db,
      $_db.playlistItems,
    ).filter((f) => f.playlistId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_playlistItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlaylistsTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> playlistItemsRefs(
    Expression<bool> Function($$PlaylistItemsTableFilterComposer f) f,
  ) {
    final $$PlaylistItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playlistItems,
      getReferencedColumn: (t) => t.playlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistItemsTableFilterComposer(
            $db: $db,
            $table: $db.playlistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlaylistsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlaylistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> playlistItemsRefs<T extends Object>(
    Expression<T> Function($$PlaylistItemsTableAnnotationComposer a) f,
  ) {
    final $$PlaylistItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playlistItems,
      getReferencedColumn: (t) => t.playlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.playlistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlaylistsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistsTable,
          Playlist,
          $$PlaylistsTableFilterComposer,
          $$PlaylistsTableOrderingComposer,
          $$PlaylistsTableAnnotationComposer,
          $$PlaylistsTableCreateCompanionBuilder,
          $$PlaylistsTableUpdateCompanionBuilder,
          (Playlist, $$PlaylistsTableReferences),
          Playlist,
          PrefetchHooks Function({bool playlistItemsRefs})
        > {
  $$PlaylistsTableTableManager(_$AppDatabase db, $PlaylistsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaylistsCompanion(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaylistsCompanion.insert(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlaylistsTable, Playlist>(table),
                  $$PlaylistsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (playlistItemsRefs) db.playlistItems,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (playlistItemsRefs)
                    await $_getPrefetchedDataByColumns<
                      Playlist,
                      $PlaylistsTable,
                      PlaylistItem,
                      $PlaylistItemsTable
                    >(
                      currentTable: table,
                      referencedTable: $$PlaylistsTableReferences
                          ._playlistItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PlaylistsTableReferences(
                            db,
                            table,
                            p0,
                          ).playlistItemsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'playlist_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlaylistsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistsTable,
      Playlist,
      $$PlaylistsTableFilterComposer,
      $$PlaylistsTableOrderingComposer,
      $$PlaylistsTableAnnotationComposer,
      $$PlaylistsTableCreateCompanionBuilder,
      $$PlaylistsTableUpdateCompanionBuilder,
      (Playlist, $$PlaylistsTableReferences),
      Playlist,
      PrefetchHooks Function({bool playlistItemsRefs})
    >;
typedef $$PlaylistItemsTableCreateCompanionBuilder =
    PlaylistItemsCompanion Function({
      required String id,
      required String playlistId,
      required String mezmurId,
      required int position,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });
typedef $$PlaylistItemsTableUpdateCompanionBuilder =
    PlaylistItemsCompanion Function({
      Value<String> id,
      Value<String> playlistId,
      Value<String> mezmurId,
      Value<int> position,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });

final class $$PlaylistItemsTableReferences
    extends BaseReferences<_$AppDatabase, $PlaylistItemsTable, PlaylistItem> {
  $$PlaylistItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlaylistsTable _playlistIdTable(_$AppDatabase db) =>
      db.playlists.createAlias('playlist_items__playlist_id__playlists__id');

  $$PlaylistsTableProcessedTableManager get playlistId {
    final $_column = $_itemColumn<String>('playlist_id')!;

    final manager = $$PlaylistsTableTableManager(
      $_db,
      $_db.playlists,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_playlistIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlaylistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistItemsTable> {
  $$PlaylistItemsTableFilterComposer({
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

  ColumnFilters<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PlaylistsTableFilterComposer get playlistId {
    final $$PlaylistsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistsTableFilterComposer(
            $db: $db,
            $table: $db.playlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistItemsTable> {
  $$PlaylistItemsTableOrderingComposer({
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

  ColumnOrderings<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlaylistsTableOrderingComposer get playlistId {
    final $$PlaylistsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistsTableOrderingComposer(
            $db: $db,
            $table: $db.playlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistItemsTable> {
  $$PlaylistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mezmurId =>
      $composableBuilder(column: $table.mezmurId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  $$PlaylistsTableAnnotationComposer get playlistId {
    final $$PlaylistsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistsTableAnnotationComposer(
            $db: $db,
            $table: $db.playlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistItemsTable,
          PlaylistItem,
          $$PlaylistItemsTableFilterComposer,
          $$PlaylistItemsTableOrderingComposer,
          $$PlaylistItemsTableAnnotationComposer,
          $$PlaylistItemsTableCreateCompanionBuilder,
          $$PlaylistItemsTableUpdateCompanionBuilder,
          (PlaylistItem, $$PlaylistItemsTableReferences),
          PlaylistItem,
          PrefetchHooks Function({bool playlistId})
        > {
  $$PlaylistItemsTableTableManager(_$AppDatabase db, $PlaylistItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> playlistId = const Value.absent(),
                Value<String> mezmurId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaylistItemsCompanion(
                id: id,
                playlistId: playlistId,
                mezmurId: mezmurId,
                position: position,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String playlistId,
                required String mezmurId,
                required int position,
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaylistItemsCompanion.insert(
                id: id,
                playlistId: playlistId,
                mezmurId: mezmurId,
                position: position,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlaylistItemsTable, PlaylistItem>(table),
                  $$PlaylistItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistId = false}) {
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
                    if (playlistId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.playlistId,
                                referencedTable: $$PlaylistItemsTableReferences
                                    ._playlistIdTable(db),
                                referencedColumn: $$PlaylistItemsTableReferences
                                    ._playlistIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$PlaylistItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistItemsTable,
      PlaylistItem,
      $$PlaylistItemsTableFilterComposer,
      $$PlaylistItemsTableOrderingComposer,
      $$PlaylistItemsTableAnnotationComposer,
      $$PlaylistItemsTableCreateCompanionBuilder,
      $$PlaylistItemsTableUpdateCompanionBuilder,
      (PlaylistItem, $$PlaylistItemsTableReferences),
      PlaylistItem,
      PrefetchHooks Function({bool playlistId})
    >;
typedef $$ReadingHistoryTableCreateCompanionBuilder =
    ReadingHistoryCompanion Function({
      required String mezmurId,
      Value<DateTime> lastReadAt,
      Value<int> rowid,
    });
typedef $$ReadingHistoryTableUpdateCompanionBuilder =
    ReadingHistoryCompanion Function({
      Value<String> mezmurId,
      Value<DateTime> lastReadAt,
      Value<int> rowid,
    });

class $$ReadingHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ReadingHistoryTable> {
  $$ReadingHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReadAt => $composableBuilder(
    column: $table.lastReadAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReadingHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ReadingHistoryTable> {
  $$ReadingHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReadAt => $composableBuilder(
    column: $table.lastReadAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReadingHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReadingHistoryTable> {
  $$ReadingHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get mezmurId =>
      $composableBuilder(column: $table.mezmurId, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReadAt => $composableBuilder(
    column: $table.lastReadAt,
    builder: (column) => column,
  );
}

class $$ReadingHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReadingHistoryTable,
          ReadingHistoryData,
          $$ReadingHistoryTableFilterComposer,
          $$ReadingHistoryTableOrderingComposer,
          $$ReadingHistoryTableAnnotationComposer,
          $$ReadingHistoryTableCreateCompanionBuilder,
          $$ReadingHistoryTableUpdateCompanionBuilder,
          (
            ReadingHistoryData,
            BaseReferences<
              _$AppDatabase,
              $ReadingHistoryTable,
              ReadingHistoryData
            >,
          ),
          ReadingHistoryData,
          PrefetchHooks Function()
        > {
  $$ReadingHistoryTableTableManager(
    _$AppDatabase db,
    $ReadingHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadingHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadingHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadingHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> mezmurId = const Value.absent(),
                Value<DateTime> lastReadAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingHistoryCompanion(
                mezmurId: mezmurId,
                lastReadAt: lastReadAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String mezmurId,
                Value<DateTime> lastReadAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingHistoryCompanion.insert(
                mezmurId: mezmurId,
                lastReadAt: lastReadAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReadingHistoryTable, ReadingHistoryData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReadingHistoryTable,
                    ReadingHistoryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReadingHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReadingHistoryTable,
      ReadingHistoryData,
      $$ReadingHistoryTableFilterComposer,
      $$ReadingHistoryTableOrderingComposer,
      $$ReadingHistoryTableAnnotationComposer,
      $$ReadingHistoryTableCreateCompanionBuilder,
      $$ReadingHistoryTableUpdateCompanionBuilder,
      (
        ReadingHistoryData,
        BaseReferences<_$AppDatabase, $ReadingHistoryTable, ReadingHistoryData>,
      ),
      ReadingHistoryData,
      PrefetchHooks Function()
    >;
typedef $$SyncStateTableCreateCompanionBuilder =
    SyncStateCompanion Function({
      Value<int> id,
      Value<int> lastCursor,
      Value<DateTime?> lastSyncedAt,
      Value<String?> statusMessage,
    });
typedef $$SyncStateTableUpdateCompanionBuilder =
    SyncStateCompanion Function({
      Value<int> id,
      Value<int> lastCursor,
      Value<DateTime?> lastSyncedAt,
      Value<String?> statusMessage,
    });

class $$SyncStateTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableFilterComposer({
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

  ColumnFilters<int> get lastCursor => $composableBuilder(
    column: $table.lastCursor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusMessage => $composableBuilder(
    column: $table.statusMessage,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStateTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableOrderingComposer({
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

  ColumnOrderings<int> get lastCursor => $composableBuilder(
    column: $table.lastCursor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusMessage => $composableBuilder(
    column: $table.statusMessage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lastCursor => $composableBuilder(
    column: $table.lastCursor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get statusMessage => $composableBuilder(
    column: $table.statusMessage,
    builder: (column) => column,
  );
}

class $$SyncStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStateTable,
          SyncStateData,
          $$SyncStateTableFilterComposer,
          $$SyncStateTableOrderingComposer,
          $$SyncStateTableAnnotationComposer,
          $$SyncStateTableCreateCompanionBuilder,
          $$SyncStateTableUpdateCompanionBuilder,
          (
            SyncStateData,
            BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
          ),
          SyncStateData,
          PrefetchHooks Function()
        > {
  $$SyncStateTableTableManager(_$AppDatabase db, $SyncStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lastCursor = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<String?> statusMessage = const Value.absent(),
              }) => SyncStateCompanion(
                id: id,
                lastCursor: lastCursor,
                lastSyncedAt: lastSyncedAt,
                statusMessage: statusMessage,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lastCursor = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<String?> statusMessage = const Value.absent(),
              }) => SyncStateCompanion.insert(
                id: id,
                lastCursor: lastCursor,
                lastSyncedAt: lastSyncedAt,
                statusMessage: statusMessage,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStateTable, SyncStateData>(table),
                  BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStateTable,
      SyncStateData,
      $$SyncStateTableFilterComposer,
      $$SyncStateTableOrderingComposer,
      $$SyncStateTableAnnotationComposer,
      $$SyncStateTableCreateCompanionBuilder,
      $$SyncStateTableUpdateCompanionBuilder,
      (
        SyncStateData,
        BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
      ),
      SyncStateData,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$ContributionOutboxTableCreateCompanionBuilder =
    ContributionOutboxCompanion Function({
      required String id,
      Value<String?> mezmurId,
      required String title,
      required String languageCode,
      required String lyricText,
      Value<String?> sourceInfo,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$ContributionOutboxTableUpdateCompanionBuilder =
    ContributionOutboxCompanion Function({
      Value<String> id,
      Value<String?> mezmurId,
      Value<String> title,
      Value<String> languageCode,
      Value<String> lyricText,
      Value<String?> sourceInfo,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$ContributionOutboxTableFilterComposer
    extends Composer<_$AppDatabase, $ContributionOutboxTable> {
  $$ContributionOutboxTableFilterComposer({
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

  ColumnFilters<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lyricText => $composableBuilder(
    column: $table.lyricText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceInfo => $composableBuilder(
    column: $table.sourceInfo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContributionOutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $ContributionOutboxTable> {
  $$ContributionOutboxTableOrderingComposer({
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

  ColumnOrderings<String> get mezmurId => $composableBuilder(
    column: $table.mezmurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lyricText => $composableBuilder(
    column: $table.lyricText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceInfo => $composableBuilder(
    column: $table.sourceInfo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContributionOutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContributionOutboxTable> {
  $$ContributionOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mezmurId =>
      $composableBuilder(column: $table.mezmurId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lyricText =>
      $composableBuilder(column: $table.lyricText, builder: (column) => column);

  GeneratedColumn<String> get sourceInfo => $composableBuilder(
    column: $table.sourceInfo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ContributionOutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContributionOutboxTable,
          ContributionOutboxData,
          $$ContributionOutboxTableFilterComposer,
          $$ContributionOutboxTableOrderingComposer,
          $$ContributionOutboxTableAnnotationComposer,
          $$ContributionOutboxTableCreateCompanionBuilder,
          $$ContributionOutboxTableUpdateCompanionBuilder,
          (
            ContributionOutboxData,
            BaseReferences<
              _$AppDatabase,
              $ContributionOutboxTable,
              ContributionOutboxData
            >,
          ),
          ContributionOutboxData,
          PrefetchHooks Function()
        > {
  $$ContributionOutboxTableTableManager(
    _$AppDatabase db,
    $ContributionOutboxTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContributionOutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContributionOutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContributionOutboxTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> mezmurId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String> lyricText = const Value.absent(),
                Value<String?> sourceInfo = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContributionOutboxCompanion(
                id: id,
                mezmurId: mezmurId,
                title: title,
                languageCode: languageCode,
                lyricText: lyricText,
                sourceInfo: sourceInfo,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> mezmurId = const Value.absent(),
                required String title,
                required String languageCode,
                required String lyricText,
                Value<String?> sourceInfo = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContributionOutboxCompanion.insert(
                id: id,
                mezmurId: mezmurId,
                title: title,
                languageCode: languageCode,
                lyricText: lyricText,
                sourceInfo: sourceInfo,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContributionOutboxTable, ContributionOutboxData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ContributionOutboxTable,
                    ContributionOutboxData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContributionOutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContributionOutboxTable,
      ContributionOutboxData,
      $$ContributionOutboxTableFilterComposer,
      $$ContributionOutboxTableOrderingComposer,
      $$ContributionOutboxTableAnnotationComposer,
      $$ContributionOutboxTableCreateCompanionBuilder,
      $$ContributionOutboxTableUpdateCompanionBuilder,
      (
        ContributionOutboxData,
        BaseReferences<
          _$AppDatabase,
          $ContributionOutboxTable,
          ContributionOutboxData
        >,
      ),
      ContributionOutboxData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LanguagesTableTableManager get languages =>
      $$LanguagesTableTableManager(_db, _db.languages);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$ArtistsTableTableManager get artists =>
      $$ArtistsTableTableManager(_db, _db.artists);
  $$AlbumsTableTableManager get albums =>
      $$AlbumsTableTableManager(_db, _db.albums);
  $$MezmursTableTableManager get mezmurs =>
      $$MezmursTableTableManager(_db, _db.mezmurs);
  $$MezmurArtistsTableTableManager get mezmurArtists =>
      $$MezmurArtistsTableTableManager(_db, _db.mezmurArtists);
  $$MezmurRenditionsTableTableManager get mezmurRenditions =>
      $$MezmurRenditionsTableTableManager(_db, _db.mezmurRenditions);
  $$LyricSectionsTableTableManager get lyricSections =>
      $$LyricSectionsTableTableManager(_db, _db.lyricSections);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$PlaylistsTableTableManager get playlists =>
      $$PlaylistsTableTableManager(_db, _db.playlists);
  $$PlaylistItemsTableTableManager get playlistItems =>
      $$PlaylistItemsTableTableManager(_db, _db.playlistItems);
  $$ReadingHistoryTableTableManager get readingHistory =>
      $$ReadingHistoryTableTableManager(_db, _db.readingHistory);
  $$SyncStateTableTableManager get syncState =>
      $$SyncStateTableTableManager(_db, _db.syncState);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$ContributionOutboxTableTableManager get contributionOutbox =>
      $$ContributionOutboxTableTableManager(_db, _db.contributionOutbox);
}
