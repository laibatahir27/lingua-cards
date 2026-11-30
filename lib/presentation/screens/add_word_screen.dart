import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/spacing.dart';
import '../../app/validators.dart';
import '../../data/decks_notifier.dart';
import '../../data/sample_data.dart';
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
  bool _found = true;

  @override
  void dispose() {
    _search.dispose();
    _meaning.dispose();
    _example.dispose();
    super.dispose();
  }

  // Fake search: only "elephant" is found. Real APIs come in a later lab.
  void _searchWord() {
    final w = _search.text.trim();
    if (w.isEmpty) {
      setState(() => _searchError = 'Please type a word');
      return;
    }
    setState(() {
      _searchError = null;
      _word = w;
      if (w.toLowerCase() == 'elephant') {
        _found = true;
        _meaning.text = _elephantMeaning;
        _example.text = _elephantExample;
        _translations
          ..clear()
          ..addAll(_elephantTranslations);
      } else {
        _found = false;
        _meaning.clear();
        _example.clear();
        _translations.clear();
      }
    });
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
                onPressed: _searchWord,
                child: const Text('SEARCH'),
              ),
            ],
          ),
          const SizedBox(height: Gap.s),

          // 2. Progress strip
          Row(
            children: [
              const _StepBox(step: '1 App cards', result: 'not found'),
              const SizedBox(width: Gap.s),
              _StepBox(
                step: '2 Dictionary API',
                result: _found ? 'found!' : 'not found',
              ),
              const SizedBox(width: Gap.s),
              _StepBox(
                step: '3 Translate API',
                result: _found ? 'done!' : 'skipped',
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
                  ImagePlaceholder(label: _word, height: 100),
                  TextButton(
                    onPressed: () =>
                        showInfo(context, 'Picture search comes in a later lab'),
                    child: const Text('[ change picture ]'),
                  ),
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
                          if (_found) const Text('/el-i-fant/'),
                        ],
                      ),
                      const SizedBox(width: Gap.s),
                      IconButton(
                        onPressed: () =>
                            showInfo(context, 'Text-to-speech comes in a later lab'),
                        icon: const Icon(Icons.volume_up),
                      ),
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
          const Text(
            'Not found? Show: "Did you mean ...?" and let the kid/parent '
            'type the meaning by hand.',
          ),
          const SizedBox(height: Gap.m),

          // 6. SAVE TO MY DECK
          PrimaryButton(label: 'SAVE TO MY DECK', onPressed: _save),
          const SizedBox(height: Gap.s),
          const Text(
            'Error state: "No internet - try again"',
            textAlign: TextAlign.center,
          ),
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