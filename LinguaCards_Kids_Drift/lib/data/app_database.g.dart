// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DeckRowsTable extends DeckRows with TableInfo<$DeckRowsTable, DeckRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeckRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalCardsMeta =
      const VerificationMeta('totalCards');
  @override
  late final GeneratedColumn<int> totalCards = GeneratedColumn<int>(
      'total_cards', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _dueCardsMeta =
      const VerificationMeta('dueCards');
  @override
  late final GeneratedColumn<int> dueCards = GeneratedColumn<int>(
      'due_cards', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _pictureMeta =
      const VerificationMeta('picture');
  @override
  late final GeneratedColumn<String> picture = GeneratedColumn<String>(
      'picture', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Apple'));
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Purple'));
  static const VerificationMeta _learnLanguageMeta =
      const VerificationMeta('learnLanguage');
  @override
  late final GeneratedColumn<String> learnLanguage = GeneratedColumn<String>(
      'learn_language', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('English'));
  static const VerificationMeta _meaningLanguagesJsonMeta =
      const VerificationMeta('meaningLanguagesJson');
  @override
  late final GeneratedColumn<String> meaningLanguagesJson =
      GeneratedColumn<String>('meaning_languages_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('["Urdu"]'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        totalCards,
        dueCards,
        picture,
        color,
        learnLanguage,
        meaningLanguagesJson
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deck_rows';
  @override
  VerificationContext validateIntegrity(Insertable<DeckRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('total_cards')) {
      context.handle(
          _totalCardsMeta,
          totalCards.isAcceptableOrUnknown(
              data['total_cards']!, _totalCardsMeta));
    }
    if (data.containsKey('due_cards')) {
      context.handle(_dueCardsMeta,
          dueCards.isAcceptableOrUnknown(data['due_cards']!, _dueCardsMeta));
    }
    if (data.containsKey('picture')) {
      context.handle(_pictureMeta,
          picture.isAcceptableOrUnknown(data['picture']!, _pictureMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('learn_language')) {
      context.handle(
          _learnLanguageMeta,
          learnLanguage.isAcceptableOrUnknown(
              data['learn_language']!, _learnLanguageMeta));
    }
    if (data.containsKey('meaning_languages_json')) {
      context.handle(
          _meaningLanguagesJsonMeta,
          meaningLanguagesJson.isAcceptableOrUnknown(
              data['meaning_languages_json']!, _meaningLanguagesJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeckRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeckRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      totalCards: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_cards'])!,
      dueCards: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}due_cards'])!,
      picture: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}picture'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color'])!,
      learnLanguage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}learn_language'])!,
      meaningLanguagesJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meaning_languages_json'])!,
    );
  }

  @override
  $DeckRowsTable createAlias(String alias) {
    return $DeckRowsTable(attachedDatabase, alias);
  }
}

class DeckRow extends DataClass implements Insertable<DeckRow> {
  final String id;
  final String name;
  final int totalCards;
  final int dueCards;
  final String picture;
  final String color;
  final String learnLanguage;
  final String meaningLanguagesJson;
  const DeckRow(
      {required this.id,
      required this.name,
      required this.totalCards,
      required this.dueCards,
      required this.picture,
      required this.color,
      required this.learnLanguage,
      required this.meaningLanguagesJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['total_cards'] = Variable<int>(totalCards);
    map['due_cards'] = Variable<int>(dueCards);
    map['picture'] = Variable<String>(picture);
    map['color'] = Variable<String>(color);
    map['learn_language'] = Variable<String>(learnLanguage);
    map['meaning_languages_json'] = Variable<String>(meaningLanguagesJson);
    return map;
  }

  DeckRowsCompanion toCompanion(bool nullToAbsent) {
    return DeckRowsCompanion(
      id: Value(id),
      name: Value(name),
      totalCards: Value(totalCards),
      dueCards: Value(dueCards),
      picture: Value(picture),
      color: Value(color),
      learnLanguage: Value(learnLanguage),
      meaningLanguagesJson: Value(meaningLanguagesJson),
    );
  }

  factory DeckRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeckRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      totalCards: serializer.fromJson<int>(json['totalCards']),
      dueCards: serializer.fromJson<int>(json['dueCards']),
      picture: serializer.fromJson<String>(json['picture']),
      color: serializer.fromJson<String>(json['color']),
      learnLanguage: serializer.fromJson<String>(json['learnLanguage']),
      meaningLanguagesJson:
          serializer.fromJson<String>(json['meaningLanguagesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'totalCards': serializer.toJson<int>(totalCards),
      'dueCards': serializer.toJson<int>(dueCards),
      'picture': serializer.toJson<String>(picture),
      'color': serializer.toJson<String>(color),
      'learnLanguage': serializer.toJson<String>(learnLanguage),
      'meaningLanguagesJson': serializer.toJson<String>(meaningLanguagesJson),
    };
  }

  DeckRow copyWith(
          {String? id,
          String? name,
          int? totalCards,
          int? dueCards,
          String? picture,
          String? color,
          String? learnLanguage,
          String? meaningLanguagesJson}) =>
      DeckRow(
        id: id ?? this.id,
        name: name ?? this.name,
        totalCards: totalCards ?? this.totalCards,
        dueCards: dueCards ?? this.dueCards,
        picture: picture ?? this.picture,
        color: color ?? this.color,
        learnLanguage: learnLanguage ?? this.learnLanguage,
        meaningLanguagesJson: meaningLanguagesJson ?? this.meaningLanguagesJson,
      );
  DeckRow copyWithCompanion(DeckRowsCompanion data) {
    return DeckRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      totalCards:
          data.totalCards.present ? data.totalCards.value : this.totalCards,
      dueCards: data.dueCards.present ? data.dueCards.value : this.dueCards,
      picture: data.picture.present ? data.picture.value : this.picture,
      color: data.color.present ? data.color.value : this.color,
      learnLanguage: data.learnLanguage.present
          ? data.learnLanguage.value
          : this.learnLanguage,
      meaningLanguagesJson: data.meaningLanguagesJson.present
          ? data.meaningLanguagesJson.value
          : this.meaningLanguagesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeckRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalCards: $totalCards, ')
          ..write('dueCards: $dueCards, ')
          ..write('picture: $picture, ')
          ..write('color: $color, ')
          ..write('learnLanguage: $learnLanguage, ')
          ..write('meaningLanguagesJson: $meaningLanguagesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, totalCards, dueCards, picture,
      color, learnLanguage, meaningLanguagesJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeckRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.totalCards == this.totalCards &&
          other.dueCards == this.dueCards &&
          other.picture == this.picture &&
          other.color == this.color &&
          other.learnLanguage == this.learnLanguage &&
          other.meaningLanguagesJson == this.meaningLanguagesJson);
}

class DeckRowsCompanion extends UpdateCompanion<DeckRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> totalCards;
  final Value<int> dueCards;
  final Value<String> picture;
  final Value<String> color;
  final Value<String> learnLanguage;
  final Value<String> meaningLanguagesJson;
  final Value<int> rowid;
  const DeckRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.totalCards = const Value.absent(),
    this.dueCards = const Value.absent(),
    this.picture = const Value.absent(),
    this.color = const Value.absent(),
    this.learnLanguage = const Value.absent(),
    this.meaningLanguagesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeckRowsCompanion.insert({
    required String id,
    required String name,
    this.totalCards = const Value.absent(),
    this.dueCards = const Value.absent(),
    this.picture = const Value.absent(),
    this.color = const Value.absent(),
    this.learnLanguage = const Value.absent(),
    this.meaningLanguagesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<DeckRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? totalCards,
    Expression<int>? dueCards,
    Expression<String>? picture,
    Expression<String>? color,
    Expression<String>? learnLanguage,
    Expression<String>? meaningLanguagesJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (totalCards != null) 'total_cards': totalCards,
      if (dueCards != null) 'due_cards': dueCards,
      if (picture != null) 'picture': picture,
      if (color != null) 'color': color,
      if (learnLanguage != null) 'learn_language': learnLanguage,
      if (meaningLanguagesJson != null)
        'meaning_languages_json': meaningLanguagesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeckRowsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? totalCards,
      Value<int>? dueCards,
      Value<String>? picture,
      Value<String>? color,
      Value<String>? learnLanguage,
      Value<String>? meaningLanguagesJson,
      Value<int>? rowid}) {
    return DeckRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      totalCards: totalCards ?? this.totalCards,
      dueCards: dueCards ?? this.dueCards,
      picture: picture ?? this.picture,
      color: color ?? this.color,
      learnLanguage: learnLanguage ?? this.learnLanguage,
      meaningLanguagesJson: meaningLanguagesJson ?? this.meaningLanguagesJson,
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
    if (totalCards.present) {
      map['total_cards'] = Variable<int>(totalCards.value);
    }
    if (dueCards.present) {
      map['due_cards'] = Variable<int>(dueCards.value);
    }
    if (picture.present) {
      map['picture'] = Variable<String>(picture.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (learnLanguage.present) {
      map['learn_language'] = Variable<String>(learnLanguage.value);
    }
    if (meaningLanguagesJson.present) {
      map['meaning_languages_json'] =
          Variable<String>(meaningLanguagesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeckRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalCards: $totalCards, ')
          ..write('dueCards: $dueCards, ')
          ..write('picture: $picture, ')
          ..write('color: $color, ')
          ..write('learnLanguage: $learnLanguage, ')
          ..write('meaningLanguagesJson: $meaningLanguagesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WordRowsTable extends WordRows with TableInfo<$WordRowsTable, WordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _deckIdMeta = const VerificationMeta('deckId');
  @override
  late final GeneratedColumn<String> deckId = GeneratedColumn<String>(
      'deck_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
      'word', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translationsJsonMeta =
      const VerificationMeta('translationsJson');
  @override
  late final GeneratedColumn<String> translationsJson = GeneratedColumn<String>(
      'translations_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _meaningMeta =
      const VerificationMeta('meaning');
  @override
  late final GeneratedColumn<String> meaning = GeneratedColumn<String>(
      'meaning', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _exampleMeta =
      const VerificationMeta('example');
  @override
  late final GeneratedColumn<String> example = GeneratedColumn<String>(
      'example', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imageEmojiMeta =
      const VerificationMeta('imageEmoji');
  @override
  late final GeneratedColumn<String> imageEmoji = GeneratedColumn<String>(
      'image_emoji', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [localId, deckId, word, translationsJson, meaning, example, imageEmoji];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_rows';
  @override
  VerificationContext validateIntegrity(Insertable<WordRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('deck_id')) {
      context.handle(_deckIdMeta,
          deckId.isAcceptableOrUnknown(data['deck_id']!, _deckIdMeta));
    } else if (isInserting) {
      context.missing(_deckIdMeta);
    }
    if (data.containsKey('word')) {
      context.handle(
          _wordMeta, word.isAcceptableOrUnknown(data['word']!, _wordMeta));
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('translations_json')) {
      context.handle(
          _translationsJsonMeta,
          translationsJson.isAcceptableOrUnknown(
              data['translations_json']!, _translationsJsonMeta));
    } else if (isInserting) {
      context.missing(_translationsJsonMeta);
    }
    if (data.containsKey('meaning')) {
      context.handle(_meaningMeta,
          meaning.isAcceptableOrUnknown(data['meaning']!, _meaningMeta));
    }
    if (data.containsKey('example')) {
      context.handle(_exampleMeta,
          example.isAcceptableOrUnknown(data['example']!, _exampleMeta));
    }
    if (data.containsKey('image_emoji')) {
      context.handle(
          _imageEmojiMeta,
          imageEmoji.isAcceptableOrUnknown(
              data['image_emoji']!, _imageEmojiMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  WordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordRow(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      deckId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}deck_id'])!,
      word: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}word'])!,
      translationsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}translations_json'])!,
      meaning: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}meaning']),
      example: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}example']),
      imageEmoji: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_emoji']),
    );
  }

  @override
  $WordRowsTable createAlias(String alias) {
    return $WordRowsTable(attachedDatabase, alias);
  }
}

class WordRow extends DataClass implements Insertable<WordRow> {
  final int localId;
  final String deckId;
  final String word;
  final String translationsJson;
  final String? meaning;
  final String? example;
  final String? imageEmoji;
  const WordRow(
      {required this.localId,
      required this.deckId,
      required this.word,
      required this.translationsJson,
      this.meaning,
      this.example,
      this.imageEmoji});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['deck_id'] = Variable<String>(deckId);
    map['word'] = Variable<String>(word);
    map['translations_json'] = Variable<String>(translationsJson);
    if (!nullToAbsent || meaning != null) {
      map['meaning'] = Variable<String>(meaning);
    }
    if (!nullToAbsent || example != null) {
      map['example'] = Variable<String>(example);
    }
    if (!nullToAbsent || imageEmoji != null) {
      map['image_emoji'] = Variable<String>(imageEmoji);
    }
    return map;
  }

  WordRowsCompanion toCompanion(bool nullToAbsent) {
    return WordRowsCompanion(
      localId: Value(localId),
      deckId: Value(deckId),
      word: Value(word),
      translationsJson: Value(translationsJson),
      meaning: meaning == null && nullToAbsent
          ? const Value.absent()
          : Value(meaning),
      example: example == null && nullToAbsent
          ? const Value.absent()
          : Value(example),
      imageEmoji: imageEmoji == null && nullToAbsent
          ? const Value.absent()
          : Value(imageEmoji),
    );
  }

  factory WordRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordRow(
      localId: serializer.fromJson<int>(json['localId']),
      deckId: serializer.fromJson<String>(json['deckId']),
      word: serializer.fromJson<String>(json['word']),
      translationsJson: serializer.fromJson<String>(json['translationsJson']),
      meaning: serializer.fromJson<String?>(json['meaning']),
      example: serializer.fromJson<String?>(json['example']),
      imageEmoji: serializer.fromJson<String?>(json['imageEmoji']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'deckId': serializer.toJson<String>(deckId),
      'word': serializer.toJson<String>(word),
      'translationsJson': serializer.toJson<String>(translationsJson),
      'meaning': serializer.toJson<String?>(meaning),
      'example': serializer.toJson<String?>(example),
      'imageEmoji': serializer.toJson<String?>(imageEmoji),
    };
  }

  WordRow copyWith(
          {int? localId,
          String? deckId,
          String? word,
          String? translationsJson,
          Value<String?> meaning = const Value.absent(),
          Value<String?> example = const Value.absent(),
          Value<String?> imageEmoji = const Value.absent()}) =>
      WordRow(
        localId: localId ?? this.localId,
        deckId: deckId ?? this.deckId,
        word: word ?? this.word,
        translationsJson: translationsJson ?? this.translationsJson,
        meaning: meaning.present ? meaning.value : this.meaning,
        example: example.present ? example.value : this.example,
        imageEmoji: imageEmoji.present ? imageEmoji.value : this.imageEmoji,
      );
  WordRow copyWithCompanion(WordRowsCompanion data) {
    return WordRow(
      localId: data.localId.present ? data.localId.value : this.localId,
      deckId: data.deckId.present ? data.deckId.value : this.deckId,
      word: data.word.present ? data.word.value : this.word,
      translationsJson: data.translationsJson.present
          ? data.translationsJson.value
          : this.translationsJson,
      meaning: data.meaning.present ? data.meaning.value : this.meaning,
      example: data.example.present ? data.example.value : this.example,
      imageEmoji:
          data.imageEmoji.present ? data.imageEmoji.value : this.imageEmoji,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordRow(')
          ..write('localId: $localId, ')
          ..write('deckId: $deckId, ')
          ..write('word: $word, ')
          ..write('translationsJson: $translationsJson, ')
          ..write('meaning: $meaning, ')
          ..write('example: $example, ')
          ..write('imageEmoji: $imageEmoji')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      localId, deckId, word, translationsJson, meaning, example, imageEmoji);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordRow &&
          other.localId == this.localId &&
          other.deckId == this.deckId &&
          other.word == this.word &&
          other.translationsJson == this.translationsJson &&
          other.meaning == this.meaning &&
          other.example == this.example &&
          other.imageEmoji == this.imageEmoji);
}

class WordRowsCompanion extends UpdateCompanion<WordRow> {
  final Value<int> localId;
  final Value<String> deckId;
  final Value<String> word;
  final Value<String> translationsJson;
  final Value<String?> meaning;
  final Value<String?> example;
  final Value<String?> imageEmoji;
  const WordRowsCompanion({
    this.localId = const Value.absent(),
    this.deckId = const Value.absent(),
    this.word = const Value.absent(),
    this.translationsJson = const Value.absent(),
    this.meaning = const Value.absent(),
    this.example = const Value.absent(),
    this.imageEmoji = const Value.absent(),
  });
  WordRowsCompanion.insert({
    this.localId = const Value.absent(),
    required String deckId,
    required String word,
    required String translationsJson,
    this.meaning = const Value.absent(),
    this.example = const Value.absent(),
    this.imageEmoji = const Value.absent(),
  })  : deckId = Value(deckId),
        word = Value(word),
        translationsJson = Value(translationsJson);
  static Insertable<WordRow> custom({
    Expression<int>? localId,
    Expression<String>? deckId,
    Expression<String>? word,
    Expression<String>? translationsJson,
    Expression<String>? meaning,
    Expression<String>? example,
    Expression<String>? imageEmoji,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (deckId != null) 'deck_id': deckId,
      if (word != null) 'word': word,
      if (translationsJson != null) 'translations_json': translationsJson,
      if (meaning != null) 'meaning': meaning,
      if (example != null) 'example': example,
      if (imageEmoji != null) 'image_emoji': imageEmoji,
    });
  }

  WordRowsCompanion copyWith(
      {Value<int>? localId,
      Value<String>? deckId,
      Value<String>? word,
      Value<String>? translationsJson,
      Value<String?>? meaning,
      Value<String?>? example,
      Value<String?>? imageEmoji}) {
    return WordRowsCompanion(
      localId: localId ?? this.localId,
      deckId: deckId ?? this.deckId,
      word: word ?? this.word,
      translationsJson: translationsJson ?? this.translationsJson,
      meaning: meaning ?? this.meaning,
      example: example ?? this.example,
      imageEmoji: imageEmoji ?? this.imageEmoji,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (deckId.present) {
      map['deck_id'] = Variable<String>(deckId.value);
    }
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (translationsJson.present) {
      map['translations_json'] = Variable<String>(translationsJson.value);
    }
    if (meaning.present) {
      map['meaning'] = Variable<String>(meaning.value);
    }
    if (example.present) {
      map['example'] = Variable<String>(example.value);
    }
    if (imageEmoji.present) {
      map['image_emoji'] = Variable<String>(imageEmoji.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordRowsCompanion(')
          ..write('localId: $localId, ')
          ..write('deckId: $deckId, ')
          ..write('word: $word, ')
          ..write('translationsJson: $translationsJson, ')
          ..write('meaning: $meaning, ')
          ..write('example: $example, ')
          ..write('imageEmoji: $imageEmoji')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DeckRowsTable deckRows = $DeckRowsTable(this);
  late final $WordRowsTable wordRows = $WordRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [deckRows, wordRows];
}

typedef $$DeckRowsTableCreateCompanionBuilder = DeckRowsCompanion Function({
  required String id,
  required String name,
  Value<int> totalCards,
  Value<int> dueCards,
  Value<String> picture,
  Value<String> color,
  Value<String> learnLanguage,
  Value<String> meaningLanguagesJson,
  Value<int> rowid,
});
typedef $$DeckRowsTableUpdateCompanionBuilder = DeckRowsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> totalCards,
  Value<int> dueCards,
  Value<String> picture,
  Value<String> color,
  Value<String> learnLanguage,
  Value<String> meaningLanguagesJson,
  Value<int> rowid,
});

class $$DeckRowsTableFilterComposer
    extends Composer<_$AppDatabase, $DeckRowsTable> {
  $$DeckRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalCards => $composableBuilder(
      column: $table.totalCards, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dueCards => $composableBuilder(
      column: $table.dueCards, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get picture => $composableBuilder(
      column: $table.picture, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get learnLanguage => $composableBuilder(
      column: $table.learnLanguage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get meaningLanguagesJson => $composableBuilder(
      column: $table.meaningLanguagesJson,
      builder: (column) => ColumnFilters(column));
}

class $$DeckRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $DeckRowsTable> {
  $$DeckRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalCards => $composableBuilder(
      column: $table.totalCards, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dueCards => $composableBuilder(
      column: $table.dueCards, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get picture => $composableBuilder(
      column: $table.picture, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get learnLanguage => $composableBuilder(
      column: $table.learnLanguage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get meaningLanguagesJson => $composableBuilder(
      column: $table.meaningLanguagesJson,
      builder: (column) => ColumnOrderings(column));
}

class $$DeckRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeckRowsTable> {
  $$DeckRowsTableAnnotationComposer({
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

  GeneratedColumn<int> get totalCards => $composableBuilder(
      column: $table.totalCards, builder: (column) => column);

  GeneratedColumn<int> get dueCards =>
      $composableBuilder(column: $table.dueCards, builder: (column) => column);

  GeneratedColumn<String> get picture =>
      $composableBuilder(column: $table.picture, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get learnLanguage => $composableBuilder(
      column: $table.learnLanguage, builder: (column) => column);

  GeneratedColumn<String> get meaningLanguagesJson => $composableBuilder(
      column: $table.meaningLanguagesJson, builder: (column) => column);
}

class $$DeckRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DeckRowsTable,
    DeckRow,
    $$DeckRowsTableFilterComposer,
    $$DeckRowsTableOrderingComposer,
    $$DeckRowsTableAnnotationComposer,
    $$DeckRowsTableCreateCompanionBuilder,
    $$DeckRowsTableUpdateCompanionBuilder,
    (DeckRow, BaseReferences<_$AppDatabase, $DeckRowsTable, DeckRow>),
    DeckRow,
    PrefetchHooks Function()> {
  $$DeckRowsTableTableManager(_$AppDatabase db, $DeckRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeckRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeckRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeckRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> totalCards = const Value.absent(),
            Value<int> dueCards = const Value.absent(),
            Value<String> picture = const Value.absent(),
            Value<String> color = const Value.absent(),
            Value<String> learnLanguage = const Value.absent(),
            Value<String> meaningLanguagesJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeckRowsCompanion(
            id: id,
            name: name,
            totalCards: totalCards,
            dueCards: dueCards,
            picture: picture,
            color: color,
            learnLanguage: learnLanguage,
            meaningLanguagesJson: meaningLanguagesJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<int> totalCards = const Value.absent(),
            Value<int> dueCards = const Value.absent(),
            Value<String> picture = const Value.absent(),
            Value<String> color = const Value.absent(),
            Value<String> learnLanguage = const Value.absent(),
            Value<String> meaningLanguagesJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DeckRowsCompanion.insert(
            id: id,
            name: name,
            totalCards: totalCards,
            dueCards: dueCards,
            picture: picture,
            color: color,
            learnLanguage: learnLanguage,
            meaningLanguagesJson: meaningLanguagesJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DeckRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DeckRowsTable,
    DeckRow,
    $$DeckRowsTableFilterComposer,
    $$DeckRowsTableOrderingComposer,
    $$DeckRowsTableAnnotationComposer,
    $$DeckRowsTableCreateCompanionBuilder,
    $$DeckRowsTableUpdateCompanionBuilder,
    (DeckRow, BaseReferences<_$AppDatabase, $DeckRowsTable, DeckRow>),
    DeckRow,
    PrefetchHooks Function()>;
typedef $$WordRowsTableCreateCompanionBuilder = WordRowsCompanion Function({
  Value<int> localId,
  required String deckId,
  required String word,
  required String translationsJson,
  Value<String?> meaning,
  Value<String?> example,
  Value<String?> imageEmoji,
});
typedef $$WordRowsTableUpdateCompanionBuilder = WordRowsCompanion Function({
  Value<int> localId,
  Value<String> deckId,
  Value<String> word,
  Value<String> translationsJson,
  Value<String?> meaning,
  Value<String?> example,
  Value<String?> imageEmoji,
});

class $$WordRowsTableFilterComposer
    extends Composer<_$AppDatabase, $WordRowsTable> {
  $$WordRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deckId => $composableBuilder(
      column: $table.deckId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get word => $composableBuilder(
      column: $table.word, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get meaning => $composableBuilder(
      column: $table.meaning, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get example => $composableBuilder(
      column: $table.example, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageEmoji => $composableBuilder(
      column: $table.imageEmoji, builder: (column) => ColumnFilters(column));
}

class $$WordRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $WordRowsTable> {
  $$WordRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deckId => $composableBuilder(
      column: $table.deckId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get word => $composableBuilder(
      column: $table.word, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get meaning => $composableBuilder(
      column: $table.meaning, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get example => $composableBuilder(
      column: $table.example, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageEmoji => $composableBuilder(
      column: $table.imageEmoji, builder: (column) => ColumnOrderings(column));
}

class $$WordRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WordRowsTable> {
  $$WordRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get deckId =>
      $composableBuilder(column: $table.deckId, builder: (column) => column);

  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson, builder: (column) => column);

  GeneratedColumn<String> get meaning =>
      $composableBuilder(column: $table.meaning, builder: (column) => column);

  GeneratedColumn<String> get example =>
      $composableBuilder(column: $table.example, builder: (column) => column);

  GeneratedColumn<String> get imageEmoji => $composableBuilder(
      column: $table.imageEmoji, builder: (column) => column);
}

class $$WordRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WordRowsTable,
    WordRow,
    $$WordRowsTableFilterComposer,
    $$WordRowsTableOrderingComposer,
    $$WordRowsTableAnnotationComposer,
    $$WordRowsTableCreateCompanionBuilder,
    $$WordRowsTableUpdateCompanionBuilder,
    (WordRow, BaseReferences<_$AppDatabase, $WordRowsTable, WordRow>),
    WordRow,
    PrefetchHooks Function()> {
  $$WordRowsTableTableManager(_$AppDatabase db, $WordRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> deckId = const Value.absent(),
            Value<String> word = const Value.absent(),
            Value<String> translationsJson = const Value.absent(),
            Value<String?> meaning = const Value.absent(),
            Value<String?> example = const Value.absent(),
            Value<String?> imageEmoji = const Value.absent(),
          }) =>
              WordRowsCompanion(
            localId: localId,
            deckId: deckId,
            word: word,
            translationsJson: translationsJson,
            meaning: meaning,
            example: example,
            imageEmoji: imageEmoji,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            required String deckId,
            required String word,
            required String translationsJson,
            Value<String?> meaning = const Value.absent(),
            Value<String?> example = const Value.absent(),
            Value<String?> imageEmoji = const Value.absent(),
          }) =>
              WordRowsCompanion.insert(
            localId: localId,
            deckId: deckId,
            word: word,
            translationsJson: translationsJson,
            meaning: meaning,
            example: example,
            imageEmoji: imageEmoji,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WordRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WordRowsTable,
    WordRow,
    $$WordRowsTableFilterComposer,
    $$WordRowsTableOrderingComposer,
    $$WordRowsTableAnnotationComposer,
    $$WordRowsTableCreateCompanionBuilder,
    $$WordRowsTableUpdateCompanionBuilder,
    (WordRow, BaseReferences<_$AppDatabase, $WordRowsTable, WordRow>),
    WordRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DeckRowsTableTableManager get deckRows =>
      $$DeckRowsTableTableManager(_db, _db.deckRows);
  $$WordRowsTableTableManager get wordRows =>
      $$WordRowsTableTableManager(_db, _db.wordRows);
}
