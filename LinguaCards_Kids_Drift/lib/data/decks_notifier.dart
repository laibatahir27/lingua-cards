import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sample_data.dart';
import 'local_store.dart';

/// ALL changes to the deck list happen in this one class.
/// Later (Drift or Firestore) only the inside of these methods changes.
/// Every method builds a NEW list: state = [...]. Changing the old list in
/// place would not update the screens.
class DecksLoadStatusNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncValue.loading();

  void loading() => state = const AsyncValue.loading();
  void loaded() => state = const AsyncValue.data(null);
  void failed(Object error, StackTrace stack) =>
      state = AsyncValue.error(error, stack);
}

final decksLoadStatusProvider =
    NotifierProvider<DecksLoadStatusNotifier, AsyncValue<void>>(
        DecksLoadStatusNotifier.new);

class DecksNotifier extends Notifier<List<Deck>> {
  int _nextId = 1;

  @override
  List<Deck> build() {
    _restore();
    return sampleDecks;
  }

  Future<void> _restore() async {
    ref.read(decksLoadStatusProvider.notifier).loading();
    try {
      final saved = await LocalStore.loadDecks();
      if (saved.isNotEmpty) {
        final currentCustom = state.where((d) => !d.isLocked).toList();
        final savedIds = saved.map((d) => d.id).toSet();
        state = [...sampleDecks, ...saved, ...currentCustom.where((d) => !savedIds.contains(d.id))];
        final ids = [...saved, ...currentCustom].map((d) => int.tryParse(d.id.replaceFirst('c', '')) ?? 0);
        _nextId = (ids.isEmpty ? 0 : ids.reduce((a, b) => a > b ? a : b)) + 1;
      }
      ref.read(decksLoadStatusProvider.notifier).loaded();
    } catch (error, stack) {
      ref.read(decksLoadStatusProvider.notifier).failed(error, stack);
    }
  }

  Future<void> reload() => _restore();

  void _save() => LocalStore.saveDecks(state);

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
    _save();
    return id;
  }

  void update(Deck deck) {
    state = [
      for (final d in state)
        if (d.id == deck.id) deck else d,
    ];
    _save();
  }

  /// Removes a deck and returns the position it had (for Undo).
  /// Its words are kept in the words list, so Undo brings everything back.
  int remove(String id) {
    final index = state.indexWhere((d) => d.id == id);
    state = state.where((d) => d.id != id).toList();
    _save();
    return index;
  }

  /// Undo for [remove].
  void restore(Deck deck, int index) {
    final list = [...state];
    list.insert(index.clamp(0, list.length), deck);
    state = list;
    _save();
  }

  /// Keeps the "N cards" numbers in step with the words of a My Deck.
  void setCount(String id, int count) {
    state = [
      for (final d in state)
        if (d.id == id) d.copyWith(totalCards: count, dueCards: count) else d,
    ];
    _save();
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
  Map<String, List<SampleCard>> build() {
    _restore();
    return const {};
  }

  Future<void> _restore() async {
    final saved = await LocalStore.loadWords();
    if (saved.isEmpty) return;
    state = saved;

  }

  void _save() => LocalStore.saveWords(state);

  void add(String deckId, SampleCard word) {
    final list = [...(state[deckId] ?? const <SampleCard>[]), word];
    state = {...state, deckId: list};
    ref.read(decksProvider.notifier).setCount(deckId, list.length);
    _save();
  }

  void removeAt(String deckId, int index) {
    final old = state[deckId] ?? const <SampleCard>[];
    if (index < 0 || index >= old.length) return;
    final list = [...old]..removeAt(index);
    state = {...state, deckId: list};
    ref.read(decksProvider.notifier).setCount(deckId, list.length);
    _save();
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
