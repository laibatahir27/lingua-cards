# LinguaCards

CS 442 Mobile Application Development, Fall 2026. Language flashcards app for kids (Flutter).
Custom decks and words are stored locally in SQLite using Drift.

## Run

```
flutter pub get
flutter run
```

## Lab: Events and Layout Polish

### What is in this commit ("lab-events")

- **One shared place for the lists:** `lib/data/decks_notifier.dart` (Riverpod `Notifier`).
  `DecksNotifier` holds the decks, `WordsNotifier` holds the words of My Decks. Screens read them with
  `ref.watch`, event handlers call the notifiers with `ref.read`. Every change builds a new list.
  Kids and settings are still in `AppState` (not part of this lab).
- **Add with validation:** New Deck, Add Word, Login and Sign up use `Form` + `validator`.
- **Open by id:** `/deck/:id` opens THAT deck. Unknown id shows "Deck not found".
- **Delete with confirmation:** swipe a deck on Home, "Delete deck" on Edit Deck, long-press a word.
- **Silver:** search My Decks, empty-list and "no match" messages, validation on every form.
- **Gold (done):** edit deck, swipe to delete with Undo, Settings switches, dark theme (`ThemeMode.system`).
- **Layout:** `Gap` (8 / 16 / 24), `ScreenBody` (max width 600) on every screen, theme text styles.
- No empty `() {}` handlers are left. Features for later labs (speech, microphone, picture search) show a short message.

### Events (Event Map)

Tick the Done column after you run each row. (Test once, then tick.)

| Screen | What the user does | What the app does | Done |
|---|---|---|---|
| Login | Taps LOGIN with a bad email | Shows "Please enter a valid email" under the field, stays | ☐ |
| Login | Taps LOGIN with a password shorter than 6 | Shows "Password must be at least 6 characters" | ☐ |
| Login | Taps LOGIN with valid email and password | Goes to Profiles (`context.go`) | ☐ |
| Login | Taps "Forgot password?" and types a bad email | Shows "Please enter a valid email" | ☐ |
| Login | Taps "Forgot password?" and types a good email | Shows "Reset link sent to ..." | ☐ |
| Login | Taps "Continue with Google" | Goes to Profiles (fake for now) | ☐ |
| Login | Taps "Sign up" | Opens Sign up (`context.push`) | ☐ |
| Sign up | Taps SIGN UP with bad email / short password / different passwords | Shows the matching error under the field | ☐ |
| Sign up | Taps SIGN UP with valid data | Goes to Profiles | ☐ |
| Sign up | Taps "Login" | Goes back | ☐ |
| Profiles | Taps a kid | Selects the kid, goes to Home | ☐ |
| Profiles | Long-presses a kid | Rename / Delete (Delete asks to confirm) | ☐ |
| Profiles | Taps "Add kid" | Asks for a name, adds the kid | ☐ |
| Profiles | Taps "Parent Zone" | Opens Settings | ☐ |
| Home | Taps a deck | Opens Deck Detail for THAT deck (`/deck/:id`) | ☐ |
| Home | Taps + (My Decks) | Opens New Deck | ☐ |
| Home | Types in "Search my decks" | List filters as you type | ☐ |
| Home | Searches a name that does not exist | Shows "No deck matches ..." | ☐ |
| Home | Swipes a My Deck left | Asks "Delete ...?"; on Delete the deck goes and a SnackBar offers Undo | ☐ |
| Home | Taps Undo | Deck comes back at the same place | ☐ |
| Home | Has no My Decks | Shows "No decks yet" + CREATE DECK | ☐ |
| Home | Taps a bottom tab | Goes to Home / Schedule / Settings | ☐ |
| New Deck | Taps SAVE DECK with an empty name | Shows "Please enter a deck name", stays | ☐ |
| New Deck | Taps SAVE DECK with a name that already exists | Shows "You already have a deck with this name" | ☐ |
| New Deck | Taps SAVE DECK with no meaning language picked | Shows "Pick at least one meaning language" | ☐ |
| New Deck | Taps SAVE DECK with valid data | Adds the deck, shows "Deck saved", opens it; Home shows it | ☐ |
| Edit Deck | Changes the name and taps SAVE DECK | Updates the deck, shows "Deck updated", goes back | ☐ |
| Edit Deck | Taps "Delete deck" | Asks "Delete this deck?"; on Delete leaves, removes, goes Home | ☐ |
| Deck Detail | Opens an id that does not exist | Shows "Deck not found" + BACK TO HOME | ☐ |
| Deck Detail | Taps STUDY / QUIZ | Opens Study / Quiz for this deck | ☐ |
| Deck Detail | Taps a language chip | Cards show that language | ☐ |
| Deck Detail | Taps a card | Shows "Text-to-speech comes in a later lab" | ☐ |
| Deck Detail | Long-presses a word (My Deck) | Asks "Delete ...?"; on Delete the word goes, count updates | ☐ |
| Deck Detail | Taps "Add word" or the pencil | Opens Add Word / Edit Deck | ☐ |
| Add Word | Taps SEARCH with an empty box | Shows "Please type a word" under the box | ☐ |
| Add Word | Searches "elephant" / another word | Fills the card / shows not found | ☐ |
| Add Word | Taps a translation chip or "+ add language" | Asks for the text, updates the chip | ☐ |
| Add Word | Taps SAVE TO MY DECK with an empty meaning | Shows "Please enter a meaning", stays | ☐ |
| Add Word | Saves a word already in the deck | Shows "... is already in this deck" | ☐ |
| Add Word | Taps SAVE TO MY DECK with valid data | Adds the word, shows "Word saved!", goes back, Deck Detail shows it | ☐ |
| Study | Taps the big card | Flips it | ☐ |
| Study | Taps Again / Good / Easy | Next card; last card goes back; daily goal goes up | ☐ |
| Study | Taps Listen / Say the word | Shows a "later lab" message | ☐ |
| Study / Quiz | Deck has no words | Shows "No words in this deck yet" + ADD WORD | ☐ |
| Quiz | Taps NEXT before choosing | Shows "Pick a picture first" | ☐ |
| Quiz | Taps a picture, then NEXT | Shows feedback, next question; last one opens Result | ☐ |
| Quiz Result | Taps RETRY WRONG CARDS | Starts a quiz with the wrong cards (or says there are none) | ☐ |
| Quiz Result | Taps BACK TO DECK | Goes to Home, then opens the deck | ☐ |
| Schedule | Taps a mission | Opens that deck | ☐ |
| Settings | Changes a setting before answering 7 + 5 | Shows "Answer the PIN question first" | ☐ |
| Settings | Answers 12, then uses a switch / time / goal / language | The value changes on screen at once | ☐ |
| Settings | Taps "Manage kid profiles" / LOG OUT | Opens Profiles / goes to Login | ☐ |
| Home states | Taps TRY AGAIN / + CREATE DECK | Goes to Home / opens New Deck | ☐ |

### Layout

Checklist per screen (code is done on all screens; tick after you check at 360, 600 and 1000 px):

| Screen | AppBar | 8/16/24 spacing | Theme text | No overflow at 360 / 600 / 1000 | Scrolls / keyboard | Empty state |
|---|---|---|---|---|---|---|
| Login | - | ☑ | ☑ | ☐ | ☑ | - |
| Sign up | ☑ | ☑ | ☑ | ☐ | ☑ | - |
| Profiles | ☑ | ☑ | ☑ | ☐ | ☑ | - |
| Home | - | ☑ | ☑ | ☐ | ☑ | ☑ |
| New / Edit Deck | ☑ | ☑ | ☑ | ☐ | ☑ | - |
| Deck Detail | ☑ | ☑ | ☑ | ☐ | ☑ | ☑ |
| Add Word | ☑ | ☑ | ☑ | ☐ | ☑ | - |
| Study | ☑ | ☑ | ☑ | ☐ | ☑ | ☑ |
| Quiz | ☑ | ☑ | ☑ | ☐ | ☑ | ☑ |
| Quiz Result | ☑ | ☑ | ☑ | ☐ | ☑ | ☑ |
| Schedule | ☑ | ☑ | ☑ | ☐ | ☑ | - |
| Settings | ☑ | ☑ | ☑ | ☐ | ☑ | - |

Screenshots (add yours): Home and Deck Detail at 360 px and 1000 px.

| Screen | 360 px | 1000 px |
|---|---|---|
| Home | `docs/home_360.png` | `docs/home_1000.png` |
| Deck Detail | `docs/detail_360.png` | `docs/detail_1000.png` |

### Folders

```
lib/
  app/           router, theme, spacing (Gap), validators
  data/          sample_data, app_state (kids, settings), decks_notifier (decks, words)
  presentation/
    screens/     one file per screen
    widgets/     AppCard, PrimaryButton, ScreenBody, DeckTile, dialogs ...
```


## LinguaCards Kids Upgrade

The existing screen routes and overall wireframe flow have been retained. This update adds the bright kids palette, offline emoji illustrations with an emoji picture picker, local storage for custom decks/words, dictionary lookup, translation, spelling hints, text-to-speech, speech recognition, and optional answer sounds.

### Run the updated app

1. Open this folder in your Flutter environment.
2. Run `flutter pub get` to install the added packages.
3. Run `flutter run` (Android microphone permission is requested when pronunciation practice is used).

### Connected services

- Dictionary definitions, phonetics and examples: `dictionaryapi.dev` (English lookup).
- Translation: MyMemory public translation endpoint (English to Urdu, Arabic, French, Spanish and Hindi).
- Speech: device/browser speech services through `flutter_tts` and `speech_to_text`.
- Custom decks and words are saved on the device using SharedPreferences.

### Important configuration note

The starter project does not contain Firebase project configuration or credentials. Parent login, Google sign-in, cloud sync, cloud progress and scheduled local notifications therefore remain demo/local features rather than verified Firebase/notification integrations. Live dictionary and translation features require an internet connection; speech recognition availability depends on the device/browser and its installed language services.

## December 2026 kids UX update

- Removed the streak chips/badge from Home and Quiz Result.
- Quiz options now test meanings (Urdu text) instead of pictures.
- Sample Urdu meanings use Urdu script and child-friendly full sentences; the study listen action speaks the English word followed by its Urdu meaning.
- Parent sign-up and login are enforced using a local on-device account store. Each signed-in email has its own saved child-profile list; newly created parents start with an empty list and can add their own children.
- Profile avatars use colorful emoji cards, and selecting a child speaks a friendly “Hi [name]!” greeting.
- The app launches with the light, colorful kids palette.

**Important prototype limitation:** this ZIP does not contain Firebase project credentials or a configured cloud backend. Parent accounts and child profiles are stored locally in the current browser/device using SharedPreferences. This demonstrates account gating and per-parent separation on that installation, but it is not production-grade authentication or cross-device/cloud privacy. For production use, connect Firebase Authentication and Firestore security rules so each parent can access only documents whose `parentUid` matches their authenticated UID.


## Lab: Connect Your Data (PDF requirement update)

### Selected data path: A — Drift (offline local database)

LinguaCards is a flashcard app where parents create their own decks and add their own vocabulary. Those records belong on the user's device and should remain available offline, so this project uses **Drift + SQLite** rather than a remote REST catalogue or shared cloud database.

| Screen / feature | Data | Source | Operations |
|---|---|---|---|
| Home — My Decks | Parent-created decks | Drift (`deck_rows`) | Read, Add, Update, Delete |
| New / Edit Deck | Deck name, picture, color and languages | Drift (`deck_rows`) | Add, Update |
| Deck Detail | Words belonging to a custom deck | Drift (`word_rows`) | Read, Delete |
| Add Word | Word, translations, meaning, example and emoji | Drift (`word_rows`) | Add |
| Study / Quiz | Cards for selected deck | Deck data provider (custom cards from Drift; built-in Ready Deck cards remain bundled sample content) | Read |
| Parent profiles and account prototype | Parent account and child profiles | SharedPreferences (local prototype only) | Add, Read, Update, Delete |
| Parent settings / progress | App settings and session progress | In-memory / SharedPreferences as currently implemented | Read, Update |

### Architecture

- `lib/data/app_database.dart` defines Drift tables and the SQLite database.
- `lib/data/local_store.dart` is the persistence adapter. UI screens do not import Drift or issue SQL.
- `lib/data/decks_notifier.dart` is the state/repository-facing layer used by screens. It restores and persists custom decks and words through `LocalStore`.
- Built-in Ready Decks and their sample cards remain bundled read-only content; custom decks and their words are stored in SQLite.
- Existing SharedPreferences custom deck/word data is migrated into Drift on the first database read. Parent account/profile preferences are not migrated because they are separate app features.

### Setup and run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

`app_database.g.dart` is generated by build_runner and should not be hand-edited. Run the build_runner command again after changing a Drift table.

### Verification checklist

- [ ] Run `flutter pub get` successfully.
- [ ] Generate `app_database.g.dart` with build_runner.
- [ ] Run the app on Android or Windows.
- [ ] Create a custom deck and add a word.
- [ ] Fully close and restart the app; confirm the deck and word remain.
- [ ] Edit and delete a custom deck; confirm the list updates.
- [ ] Confirm no API keys, keystores or service-account files are committed.

### Current scope / honest limitations

This update completes the **local Drift data path for custom decks and words**. Firebase Authentication, Firestore cloud sync, and remote REST persistence are not configured in this project. Parent account authentication remains a local prototype and must not be treated as production security. Git commit/push checkpoints are recorded in this repository and pushed to GitHub. The PDF's loading/error/empty UI checklist and runtime restart tests still need to be exercised on a Flutter-enabled machine before claiming those checks passed.



### Home verification to-do list
- [ ] Confirm Home displays custom decks loaded from Drift.
- [ ] Check Home loading, error, and empty states.
- [ ] Add a word and confirm it appears in the selected deck.
- [ ] Restart the app and confirm saved data remains.
