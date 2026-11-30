import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/app_state.dart';
import '../../data/decks_notifier.dart';
import '../../data/sample_data.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/language_chips.dart';
import '../widgets/dialogs.dart';
import '../widgets/no_words_view.dart';
import '../widgets/screen_body.dart';
import '../../app/spacing.dart';

/// Screen 6: Study Mode  [HW] [FB] [NLP]
class StudyScreen extends ConsumerStatefulWidget {
  const StudyScreen({super.key, required this.deckId});

  final String deckId;

  @override
  ConsumerState<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends ConsumerState<StudyScreen> {
  String _lang = 'UR';
  bool _flipped = false;
  int _index = 0;

  // Again / Good / Easy: go to the next card, finish at the last card.
  // Later: save the next review date in Firebase.
  void _rate() {
    final total = ref.read(deckWordsProvider(widget.deckId)).length;
    AppState.instance.cardDone();
    if (_index + 1 >= total) {
      context.pop();
      return;
    }
    setState(() {
      _index++;
      _flipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final words = ref.watch(deckWordsProvider(widget.deckId));

    if (words.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Study')),
        body: NoWordsView(deckId: widget.deckId),
      );
    }

    final card = words[_index];
    final meaning = card.translations[_lang] ?? '-';
    final langName = languageNames[_lang] ?? _lang;
    final example = card.example;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Study'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: Gap.m),
            child: Center(child: Text('${_index + 1} / ${words.length}')),
          ),
        ],
      ),
      body: ScreenBody(child: ListView(
        padding: const EdgeInsets.all(Gap.m),
        children: [
          // 1. Progress bar
          LinearProgressIndicator(value: (_index + 1) / words.length),
          const SizedBox(height: Gap.m),

          // 2. Language chips
          LanguageChips(
            selected: _lang,
            onSelected: (code) => setState(() => _lang = code),
          ),
          const SizedBox(height: Gap.m),

          // 3 + 4. Big card: tap to flip (front: word, back: meaning)
          AspectRatio(
            aspectRatio: 1.3,
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => setState(() => _flipped = !_flipped),
                child: Padding(
                  padding: const EdgeInsets.all(Gap.m),
                  child: _flipped
                      ? Column(
                          children: [
                            Text(
                              '$meaning ($langName)',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: Gap.s),
                            const Expanded(
                              child: SizedBox(
                                width: double.infinity,
                                child: ImagePlaceholder(),
                              ),
                            ),
                            const SizedBox(height: Gap.s),
                            if (example != null && example.isNotEmpty)
                              Text('Example: $example'),
                          ],
                        )
                      : Column(
                          children: [
                            const Expanded(
                              child: SizedBox(
                                width: double.infinity,
                                child: ImagePlaceholder(),
                              ),
                            ),
                            const SizedBox(height: Gap.s),
                            Text(
                              card.word,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: Gap.s),
                            const Text('(tap card to flip)'),
                          ],
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: Gap.m),

          // 5 + 6. Listen / Say the word
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: () =>
                      showInfo(context, 'Text-to-speech comes in a later lab'),
                  icon: const Icon(Icons.volume_up),
                  label: const Text('Listen'),
                ),
              ),
              const SizedBox(width: Gap.s),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: () =>
                      showInfo(context, 'Microphone comes in a later lab'),
                  icon: const Icon(Icons.mic),
                  label: const Text('Say the word'),
                ),
              ),
            ],
          ),
          const SizedBox(height: Gap.m),

          // 7. Again / Good / Easy
          Row(
            children: [
              _RateButton(label: 'Again', next: 'next: 1 day', onPressed: _rate),
              const SizedBox(width: Gap.s),
              _RateButton(label: 'Good', next: 'next: 3 days', onPressed: _rate),
              const SizedBox(width: Gap.s),
              _RateButton(label: 'Easy', next: 'next: 7 days', onPressed: _rate),
            ],
          ),
          const SizedBox(height: Gap.s),
          const Text('Spaced repetition', textAlign: TextAlign.center),
        ],
      )),
    );
  }
}

class _RateButton extends StatelessWidget {
  const _RateButton({
    required this.label,
    required this.next,
    required this.onPressed,
  });

  final String label;
  final String next;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: Gap.s),
        ),
        onPressed: onPressed,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(next, style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}