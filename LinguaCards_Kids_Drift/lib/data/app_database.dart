import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class DeckRows extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get totalCards => integer().withDefault(const Constant(0))();
  IntColumn get dueCards => integer().withDefault(const Constant(0))();
  TextColumn get picture => text().withDefault(const Constant('Apple'))();
  TextColumn get color => text().withDefault(const Constant('Purple'))();
  TextColumn get learnLanguage => text().withDefault(const Constant('English'))();
  TextColumn get meaningLanguagesJson => text().withDefault(const Constant('["Urdu"]'))();
  @override
  Set<Column> get primaryKey => {id};
}

class WordRows extends Table {
  IntColumn get localId => integer().autoIncrement()();
  TextColumn get deckId => text()();
  TextColumn get word => text()();
  TextColumn get translationsJson => text()();
  TextColumn get meaning => text().nullable()();
  TextColumn get example => text().nullable()();
  TextColumn get imageEmoji => text().nullable()();
  @override
  List<Set<Column>> get uniqueKeys => [];
}

@DriftDatabase(tables: [DeckRows, WordRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'linguacards_data'));

  @override
  int get schemaVersion => 1;
}

final appDatabase = AppDatabase();
