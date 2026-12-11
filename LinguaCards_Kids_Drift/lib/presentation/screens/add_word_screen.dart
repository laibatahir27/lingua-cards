import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/spacing.dart';
import '../../app/validators.dart';
import '../../data/decks_notifier.dart';
import '../../data/sample_data.dart';
import '../../services/language_service.dart';
import '../../services/speech_service.dart';
import '../widgets/dialogs.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

/// Screen 5: Add Word (Search + API)  [API] [NLP] [HW] [FB]
class AddWordScreen extends ConsumerStatefulWidget {
  const AddWordScreen({super.key, required this.deckId});

  final String deckId;

  @override
  ConsumerState<AddWordScreen> createState() => _AddWordScreenState();
}

class _AddWordScreenState extends ConsumerState<AddWordScreen> {
  static const _elephantMeaning =
      'A very big animal with a long nose called a trunk.';
  static const _elephantExample = 'The elephant is big.';
  static const _elephantTranslations = {
    'UR': 'haathi',
    'AR': 'fil',
    'FR': 'elephant',
    'ES': 'elefante',
  };

  final _formKey = GlobalKey<FormState>();
  String? _searchError;
  final _search = TextEditingController(text: 'elephant');
  final _meaning = TextEditingController(text: _elephantMeaning);
  final _example = TextEditingController(text: _elephantExample);
  final Map<String, String> _translations = {..._elephantTranslations};
  String _word = 'elephant';
  String _pictureEmoji = '🐘';
  bool _found = false;
  bool _fromAppCards = false;
  bool _loading = false;
  String _phonetic = '';
  String? _apiError;
  final _languageService = LanguageService();

  @override
  void dispose() {
    _search.dispose();
    _meaning.dispose();
    _example.dispose();
    super.dispose();
  }

  // Search live dictionary data and fetch translations for the selected word.
  Future<void> _searchWord() async {
    final w = _search.text.trim();
    if (w.isEmpty) { setState(() => _searchError = 'Please type a word'); return; }
    setState(() { _searchError = null; _apiError = null; _loading = true; _found = false; _fromAppCards = false; });
    // Reuse the bundled flashcards first; call the network only for new words.
    final localMatches = sampleCards.where((card) => card.word.toLowerCase() == w.toLowerCase()).toList();
    final local = localMatches.isEmpty ? null : localMatches.first;
    if (local != null) {
      setState(() {
        _word = local.word;
        _fromAppCards = true;
        _phonetic = '';
        _meaning.text = local.meaning ?? 'A word from the LinguaCards starter collection.';
        _example.text = local.example ?? '';
        _translations..clear()..addAll(local.translations);
        _found = true;
        _loading = false;
      });
      return;
    }
    try {
      final result = await _languageService.lookup(w);
      if (!mounted) return;
      setState(() {
        _word = result.word;
        _phonetic = result.phonetic;
        _meaning.text = result.meaning;
        _example.text = result.example;
        _translations..clear()..addAll(result.translations);
        _found = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _word = w;
        _meaning.clear();
        _example.clear();
        _translations..clear()..addAll({'EN': w});
        _apiError = 'Could not fetch this word. Check the spelling or enter its meaning manually.';
      });
    } finally { if (mounted) setState(() => _loading = false); }
  }

  Future<void> _choosePicture() async {
    const choices = ['🐘','🐱','🐶','🐟','🦁','🦉','🍎','🍌','🍊','🌼','🦋','🐰','🚗','⭐','🌈','🎈'];
    final picked = await showModalBottomSheet<String>(context: context, builder: (context) => SafeArea(child: Padding(padding: const EdgeInsets.all(Gap.m), child: Wrap(spacing: Gap.m, runSpacing: Gap.m, children: [for (final item in choices) InkWell(onTap: () => Navigator.pop(context, item), child: Container(width: 58, height: 58, alignment: Alignment.center, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(16)), child: Text(item, style: const TextStyle(fontSize: 32))))]))));
    if (picked != null && mounted) setState(() => _pictureEmoji = picked);
  }

  Future<void> _editTranslation(String code) async {
    final v = await askText(
      context,
      title: 'Translation ($code)',
      initial: _translations[code] ?? '',
    );
    if (!mounted || v == null) return;
    setState(() {
      if (v.isEmpty) {
        _translations.remove(code);
      } else {
        _translations[code] = v;
      }
    });
  }

  Future<void> _addLanguage() async {
    final code = await askText(
      context,
      title: 'Language code',
      hint: 'e.g. HI',
    );
    if (!mounted || code == null || code.isEmpty) return;
    final upper = code.toUpperCase();
    final v = await askText(context, title: 'Meaning in $upper');
    if (!mounted || v == null || v.isEmpty) return;
    setState(() => _translations[upper] = v);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return; // shows the red message
    final exists = ref
        .read(deckWordsProvider(widget.deckId))
        .any((w) => w.word.toLowerCase() == _word.toLowerCase());
    if (exists) {
      showInfo(context, '"$_word" is already in this deck');
      return;
    }
    final card = SampleCard(
      word: _word,
      translations: {'EN': _word, ..._translations},
      meaning: _meaning.text.trim(),
      example: _example.text.trim(),
      imageEmoji: _pictureEmoji,
    );
    ref.read(wordsProvider.notifier).add(widget.deckId, card);
    showInfo(context, 'Word saved!');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Word')),
      body: ScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
        padding: const EdgeInsets.all(Gap.m),
        children: [
          // 1. Search box + SEARCH button
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _searchWord(),
                  decoration: InputDecoration(errorText: _searchError),
                ),
              ),
              const SizedBox(width: Gap.s),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(48, 56)),
                onPressed: _loading ? null : _searchWord,
                child: _loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('SEARCH'),
              ),
            ],
          ),
          const SizedBox(height: Gap.s),

          // 2. Progress strip
          Row(
            children: [
              _StepBox(step: '1 App cards', result: _fromAppCards ? 'found!' : 'not found'),
              const SizedBox(width: Gap.s),
              _StepBox(
                step: '2 Dictionary API',
                result: _loading ? 'loading...' : _found ? 'found!' : 'waiting',
              ),
              const SizedBox(width: Gap.s),
              _StepBox(
                step: '3 Translate API',
                result: _loading ? 'loading...' : _found ? 'done!' : 'waiting',
              ),
            ],
          ),
          const SizedBox(height: Gap.m),

          // 3. Word card: picture, word, phonetic, speaker
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Gap.m),
              child: Column(
                children: [
                  ImagePlaceholder(label: _word, height: 100, emoji: _pictureEmoji),
                  TextButton(onPressed: _choosePicture, child: const Text('[ change picture ]')), 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            _word,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          if (_phonetic.isNotEmpty) Text(_phonetic),
                        ],
                      ),
                      const SizedBox(width: Gap.s),
                      IconButton(tooltip: 'Hear the word', onPressed: () => SpeechService.instance.speak(_word), icon: const Icon(Icons.volume_up)),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 4. Simple meaning and example (auto-filled, editable)
          const SectionTitle('Meaning (simple words)'),
          TextFormField(
            controller: _meaning,
            maxLines: 2,
            validator: (v) =>
                Validators.required(v, 'Please enter a meaning'),
          ),
          const SectionTitle('Example'),
          TextField(controller: _example),

          // 5. Translations (editable, add more)
          const SectionTitle('Translations (tap to edit)'),
          Wrap(
            spacing: Gap.s,
            children: [
              for (final e in _translations.entries)
                ActionChip(
                  label: Text('${e.key} ${e.value}'),
                  onPressed: () => _editTranslation(e.key),
                ),
              ActionChip(
                label: const Text('+ add language'),
                onPressed: _addLanguage,
              ),
            ],
          ),
          const SizedBox(height: Gap.m),
          if (_apiError != null)
            Card(color: Theme.of(context).colorScheme.tertiaryContainer, child: Padding(padding: const EdgeInsets.all(Gap.s), child: Text(_apiError!))),
          if (LanguageService.spellingSuggestion(_search.text) case final suggestion?)
            Align(alignment: Alignment.centerLeft, child: TextButton.icon(onPressed: () { _search.text = suggestion; _searchWord(); }, icon: const Icon(Icons.auto_fix_high), label: Text('Did you mean $suggestion?'))),
          const SizedBox(height: Gap.m),

          // 6. SAVE TO MY DECK
          PrimaryButton(label: 'SAVE TO MY DECK', onPressed: _save),
          const SizedBox(height: Gap.s),
          const Text('Dictionary: dictionaryapi.dev  •  Translations: MyMemory', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
        ],
      )),
      ),
    );
  }
}

class _StepBox extends StatelessWidget {
  const _StepBox({required this.step, required this.result});

  final String step;
  final String result;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(Gap.s),
          child: Column(
            children: [
              Text(
                step,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: Gap.s),
              Text(
                result,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}