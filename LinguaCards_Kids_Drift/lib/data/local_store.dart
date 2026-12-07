import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_database.dart';
import 'sample_data.dart';

/// Drift-backed local persistence. Screens and notifiers do not depend on Drift.
class LocalStore {
  static const _legacyDecksKey = 'linguacards.customDecks.v1';
  static const _legacyWordsKey = 'linguacards.customWords.v1';
  static Future<void>? _migrationFuture;

  static AppDatabase get _db => appDatabase;

  static Future<void> _migrateLegacyPreferences() =>
      _migrationFuture ??= _performLegacyMigration();

  static Future<void> _performLegacyMigration() async {
    final prefs = await SharedPreferences.getInstance();
    final legacyDecks = prefs.getString(_legacyDecksKey);
    final legacyWords = prefs.getString(_legacyWordsKey);
    if (legacyDecks == null && legacyWords == null) return;

    await _db.transaction(() async {
      if (legacyDecks != null && (await _db.select(_db.deckRows).get()).isEmpty) {
        try {
          final rows = (jsonDecode(legacyDecks) as List).cast<Map>();
          for (final row in rows) {
            await _db.into(_db.deckRows).insertOnConflictUpdate(DeckRowsCompanion.insert(
              id: row['id'] as String,
              name: row['name'] as String,
              totalCards: Value(row['totalCards'] as int? ?? 0),
              dueCards: Value(row['dueCards'] as int? ?? 0),
              picture: Value(row['picture'] as String? ?? 'Apple'),
              color: Value(row['color'] as String? ?? 'Purple'),
              learnLanguage: Value(row['learnLanguage'] as String? ?? 'English'),
              meaningLanguagesJson: Value(jsonEncode(row['meaningLanguages'] ?? ['Urdu'])),
            ));
          }
        } catch (_) {
          // Keep the original preference value so it can be recovered manually.
        }
      }
      if (legacyWords != null && (await _db.select(_db.wordRows).get()).isEmpty) {
        try {
          final decoded = jsonDecode(legacyWords) as Map<String, dynamic>;
          for (final entry in decoded.entries) {
            for (final item in (entry.value as List).cast<Map>()) {
              await _db.into(_db.wordRows).insert(WordRowsCompanion.insert(
                deckId: entry.key,
                word: item['word'] as String,
                translationsJson: jsonEncode(item['translations'] ?? {}),
                meaning: Value(item['meaning'] as String?),
                example: Value(item['example'] as String?),
                imageEmoji: Value(item['imageEmoji'] as String?),
              ));
            }
          }
        } catch (_) {
          // Leave legacy data untouched if its format is unexpected.
        }
      }
    });
    await prefs.remove(_legacyDecksKey);
    await prefs.remove(_legacyWordsKey);
  }

  static Future<List<Deck>> loadDecks() async {
    await _migrateLegacyPreferences();
    final rows = await (_db.select(_db.deckRows)..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    return rows.map((r) => Deck(
      id: r.id,
      name: r.name,
      totalCards: r.totalCards,
      dueCards: r.dueCards,
      isLocked: false,
      picture: r.picture,
      color: r.color,
      learnLanguage: r.learnLanguage,
      meaningLanguages: Set<String>.from(jsonDecode(r.meaningLanguagesJson) as List),
    )).toList();
  }

  static Future<void> saveDecks(List<Deck> decks) async {
    await _migrateLegacyPreferences();
    await _db.transaction(() async {
      final custom = decks.where((d) => !d.isLocked).toList();
      final ids = custom.map((d) => d.id).toSet();
      final existing = await _db.select(_db.deckRows).get();
      for (final row in existing) {
        if (!ids.contains(row.id)) {
          await (_db.delete(_db.deckRows)..where((t) => t.id.equals(row.id))).go();
        }
      }
      for (final d in custom) {
        await _db.into(_db.deckRows).insertOnConflictUpdate(DeckRowsCompanion.insert(
          id: d.id,
          name: d.name,
          totalCards: Value(d.totalCards),
          dueCards: Value(d.dueCards),
          picture: Value(d.picture),
          color: Value(d.color),
          learnLanguage: Value(d.learnLanguage),
          meaningLanguagesJson: Value(jsonEncode(d.meaningLanguages.toList())),
        ));
      }
    });
  }

  static Future<Map<String, List<SampleCard>>> loadWords() async {
    await _migrateLegacyPreferences();
    final rows = await (_db.select(_db.wordRows)..orderBy([(t) => OrderingTerm.asc(t.localId)])).get();
    final result = <String, List<SampleCard>>{};
    for (final r in rows) {
      result.putIfAbsent(r.deckId, () => []).add(SampleCard(
        word: r.word,
        translations: Map<String, String>.from(jsonDecode(r.translationsJson) as Map),
        meaning: r.meaning,
        example: r.example,
        imageEmoji: r.imageEmoji,
      ));
    }
    return result;
  }

  static Future<void> saveWords(Map<String, List<SampleCard>> words) async {
    await _migrateLegacyPreferences();
    await _db.transaction(() async {
      await _db.delete(_db.wordRows).go();
      for (final entry in words.entries) {
        for (final word in entry.value) {
          await _db.into(_db.wordRows).insert(WordRowsCompanion.insert(
            deckId: entry.key,
            word: word.word,
            translationsJson: jsonEncode(word.translations),
            meaning: Value(word.meaning),
            example: Value(word.example),
            imageEmoji: Value(word.imageEmoji),
          ));
        }
      }
    });
  }
}
