// Starting (fake) data. Live changes (new decks, kids, words) are in app_state.dart.

class Deck {
  final String id;
  final String name;
  final int totalCards;
  final int dueCards;
  final bool isLocked; // true = Ready Deck (fixed cards)
  final String picture;
  final String color;
  final String learnLanguage;
  final Set<String> meaningLanguages;

  const Deck({
    required this.id,
    required this.name,
    required this.totalCards,
    required this.dueCards,
    required this.isLocked,
    this.picture = 'Apple',
    this.color = 'Purple',
    this.learnLanguage = 'English',
    this.meaningLanguages = const {'Urdu'},
  });

  Deck copyWith({
    String? name,
    int? totalCards,
    int? dueCards,
    String? picture,
    String? color,
    String? learnLanguage,
    Set<String>? meaningLanguages,
  }) =>
      Deck(
        id: id,
        name: name ?? this.name,
        totalCards: totalCards ?? this.totalCards,
        dueCards: dueCards ?? this.dueCards,
        isLocked: isLocked,
        picture: picture ?? this.picture,
        color: color ?? this.color,
        learnLanguage: learnLanguage ?? this.learnLanguage,
        meaningLanguages: meaningLanguages ?? this.meaningLanguages,
      );
}

const sampleDecks = [
  Deck(id: '1', name: 'Animals', totalCards: 40, dueCards: 12, isLocked: true),
  Deck(id: '2', name: 'Fruits', totalCards: 25, dueCards: 4, isLocked: true),
  Deck(id: '3', name: 'Colors', totalCards: 18, dueCards: 2, isLocked: true),
  Deck(id: '4', name: 'Numbers', totalCards: 30, dueCards: 0, isLocked: true),
  Deck(id: '5', name: 'Family', totalCards: 20, dueCards: 0, isLocked: true),
  Deck(id: '6', name: 'Body Parts', totalCards: 22, dueCards: 0, isLocked: true),
];

class KidProfile {
  final String name;
  final int stars;
  const KidProfile({required this.name, required this.stars});

  KidProfile copyWith({String? name, int? stars}) =>
      KidProfile(name: name ?? this.name, stars: stars ?? this.stars);
}

const sampleKids = [
  KidProfile(name: 'Ali', stars: 12),
  KidProfile(name: 'Sara', stars: 31),
  KidProfile(name: 'Zain', stars: 7),
];

class SampleCard {
  final String word;
  final Map<String, String> translations; // language code -> meaning
  final String? meaning;
  final String? example;

  const SampleCard({
    required this.word,
    required this.translations,
    this.meaning,
    this.example,
  });
}

const languageCodes = ['EN', 'UR', 'AR', 'FR'];

const languageNames = {
  'EN': 'English',
  'UR': 'Urdu',
  'AR': 'Arabic',
  'FR': 'French',
};

const sampleCards = [
  SampleCard(
    word: 'Cat',
    translations: {'EN': 'Cat', 'UR': 'billi', 'AR': 'qitta', 'FR': 'chat'},
    example: 'The cat is small.',
  ),
  SampleCard(
    word: 'Dog',
    translations: {'EN': 'Dog', 'UR': 'kutta', 'AR': 'kalb', 'FR': 'chien'},
    example: 'The dog is big.',
  ),
  SampleCard(
    word: 'Fish',
    translations: {'EN': 'Fish', 'UR': 'machli', 'AR': 'samak', 'FR': 'poisson'},
    example: 'The fish can swim.',
  ),
  SampleCard(
    word: 'Lion',
    translations: {'EN': 'Lion', 'UR': 'sher', 'AR': 'asad', 'FR': 'lion'},
    example: 'The lion is strong.',
  ),
  SampleCard(
    word: 'Owl',
    translations: {'EN': 'Owl', 'UR': 'ullu', 'AR': 'booma', 'FR': 'hibou'},
    example: 'The owl can fly.',
  ),
];

class Mission {
  final String time;
  final String deckId;
  final String deckName;
  final int cards;
  const Mission({
    required this.time,
    required this.deckId,
    required this.deckName,
    required this.cards,
  });
}

const sampleMissions = [
  Mission(time: '9:00 AM', deckId: '1', deckName: 'Animals', cards: 12),
  Mission(time: '2:00 PM', deckId: '2', deckName: 'Fruits', cards: 4),
  Mission(time: '8:00 PM', deckId: '3', deckName: 'Colors', cards: 2),
];

// Next 7 days: (day letter, cards due)
const weekDue = [
  ('M', 18),
  ('T', 10),
  ('W', 6),
  ('T', 9),
  ('F', 0),
  ('S', 4),
  ('S', 7),
];

/// Passed from Quiz to Quiz Result.
class QuizResultData {
  final String deckId;
  final int score;
  final int total;
  final List<SampleCard> wrong;

  const QuizResultData({
    required this.deckId,
    required this.score,
    required this.total,
    required this.wrong,
  });
}