import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/decks_notifier.dart';
import '../../data/sample_data.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/no_words_view.dart';
import '../widgets/dialogs.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../../app/spacing.dart';

/// Screen 7: Quiz  [HW]
/// [words] is only set when retrying wrong cards from the result screen.
class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key, required this.deckId, this.words});

  final String deckId;
  final List<SampleCard>? words;

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  late final List<SampleCard> _all;
  late final List<SampleCard> _questions;
  final List<SampleCard> _wrong = [];
  List<String> _options = const [];
  int _correctIndex = 0;
  int _q = 0;
  int _score = 0;
  int? _selected;

  @override
  void initState() {
    super.initState();
    _all = ref.read(deckWordsProvider(widget.deckId));
    _questions = (widget.words ?? _all).take(10).toList();
    if (_questions.isNotEmpty) _buildOptions();
  }

  // Correct word + up to 3 wrong words from the same deck.
  void _buildOptions() {
    final correct = _questions[_q];
    final others = _all.where((w) => w.word != correct.word).toList();
    final picked = <SampleCard>[];
    for (var i = 0; i < others.length && picked.length < 3; i++) {
      picked.add(others[(i + _q) % others.length]);
    }
    final options = [correct, ...picked];
    final pos = _q % options.length;
    options.removeAt(0);
    options.insert(pos, correct);
    _options = options.map((w) => w.word).toList();
    _correctIndex = pos;
  }

  void _answer(int i) {
    setState(() {
      _selected = i;
      if (i == _correctIndex) {
        _score++;
      } else {
        _wrong.add(_questions[_q]);
      }
    });
  }

  void _next() {
    if (_selected == null) {
      showInfo(context, 'Pick a picture first');
      return;
    }
    if (_q + 1 >= _questions.length) {
      context.pushReplacement(
        '/result',
        extra: QuizResultData(
          deckId: widget.deckId,
          score: _score,
          total: _questions.length,
          wrong: _wrong,
        ),
      );
      return;
    }
    setState(() {
      _q++;
      _selected = null;
      _buildOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: NoWordsView(deckId: widget.deckId),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: Gap.m),
            child: Center(child: Text('${_q + 1} / ${_questions.length}')),
          ),
        ],
      ),
      body: ScreenBody(child: ListView(
        padding: const EdgeInsets.all(Gap.m),
        children: [
          // 1. Progress dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < _questions.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Gap.s),
                  child: Icon(
                    i <= _q ? Icons.circle : Icons.circle_outlined,
                    size: 12,
                  ),
                ),
            ],
          ),
          const SizedBox(height: Gap.m),

          // 2. Question card with the word and a speaker button
          const Text('Which picture is...', textAlign: TextAlign.center),
          const SizedBox(height: Gap.s),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Gap.m),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _questions[_q].word,
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: Gap.s),
                  IconButton(
                    onPressed: () =>
                        showInfo(context, 'Text-to-speech comes in a later lab'),
                    icon: const Icon(Icons.volume_up),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Gap.m),

          // 3. 2x2 picture options
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: Gap.s,
            mainAxisSpacing: Gap.s,
            children: [
              for (var i = 0; i < _options.length; i++)
                Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      width: _selected == i ? 3 : 1,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  child: InkWell(
                    onTap: _selected == null ? () => _answer(i) : null,
                    child: Padding(
                      padding: const EdgeInsets.all(Gap.s),
                      child: ImagePlaceholder(label: _options[i]),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Gap.m),

          // 4 + 5. Feedback: right / wrong
          if (_selected != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
                child: Text(
                  _selected == _correctIndex
                      ? 'Great! +1 star'
                      : 'Try again! You can do it',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          const SizedBox(height: Gap.m),

          PrimaryButton(label: 'NEXT', onPressed: _next),
        ],
      )),
    );
  }
}