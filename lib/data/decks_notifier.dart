import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sample_data.dart';

/// ALL changes to the deck list happen in this one class.
/// Later (Drift or Firestore) only the inside of these methods changes.
/// Every method builds a NEW list: state = [...]. Changing the old list in
/// place would not update the screens.
class DecksNotifier extends Notifier<List<Deck>> {
  int _nextId = 1;

  @override
  List<Deck> build() => sampleDecks;

  /// Adds a My Deck and returns its new id.
  String add({
    required String name,
    required String picture,
    required String color,
    required String learnLanguage,
    required Set<String> meaningLanguages,
  }) {
    final id = 'c${_nextId++}';
    state = [
      ...state,
      Deck(
        id: id,
        name: name,
        totalCards: 0,
        dueCards: 0,
        isLocked: false,
        picture: picture,
        color: color,
        learnLanguage: learnLanguage,
        meaningLanguages: meaningLanguages,
      ),
    ];
    return id;
  }

  void update(Deck deck) {
    state = [
      for (final d in state)
        if (d.id == deck.id) deck else d,
    ];
  }

  /// Removes a deck and returns the position it had (for Undo).
  /// Its words are kept in the words list, so Undo brings everything back.
  int remove(String id) {
    final index = state.indexWhere((d) => d.id == id);
    state = state.where((d) => d.id != id).toList();
    return index;
  }

  /// Undo for [remove].
  void restore(Deck deck, int index) {
    final list = [...state];
    list.insert(index.clamp(0, list.length), deck);
    state = list;
  }

  /// Keeps the "N cards" numbers in step with the words of a My Deck.
  void setCount(String id, int count) {
    state = [
      for (final d in state)
        if (d.id == id) d.copyWith(totalCards: count, dueCards: count) else d,
    ];
  }
}

final decksProvider =
    NotifierProvider<DecksNotifier, List<Deck>>(DecksNotifier.new);

/// One deck by id, or null if it does not exist ("Deck not found").
final deckProvider = Provider.family<Deck?, String>((ref, id) {
  for (final d in ref.watch(decksProvider)) {
    if (d.id == id) return d;
  }
  return null;
});

/// The words typed into My Decks (deck id -> words).
class WordsNotifier extends Notifier<Map<String, List<SampleCard>>> {
  @override
  Map<String, List<SampleCard>> build() => const {};

  void add(String deckId, SampleCard word) {
    final list = [...(state[deckId] ?? const <SampleCard>[]), word];
    state = {...state, deckId: list};
    ref.read(decksProvider.notifier).setCount(deckId, list.length);
  }

  void removeAt(String deckId, int index) {
    final old = state[deckId] ?? const <SampleCard>[];
    if (index < 0 || index >= old.length) return;
    final list = [...old]..removeAt(index);
    state = {...state, deckId: list};
    ref.read(decksProvider.notifier).setCount(deckId, list.length);
  }
}

final wordsProvider =
    NotifierProvider<WordsNotifier, Map<String, List<SampleCard>>>(
        WordsNotifier.new);

/// The words of one deck: Ready Decks have fixed cards, My Decks use the list.
final deckWordsProvider = Provider.family<List<SampleCard>, String>((ref, id) {
  final deck = ref.watch(deckProvider(id));
  if (deck == null) return const [];
  if (deck.isLocked) return sampleCards;
  return ref.watch(wordsProvider)[id] ?? const [];
});
