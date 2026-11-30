import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/app_state.dart';
import '../../data/sample_data.dart';
import '../widgets/app_card.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/primary_button.dart';
import '../widgets/dialogs.dart';
import '../widgets/section_title.dart';
import '../widgets/screen_body.dart';
import '../../app/spacing.dart';

/// Screen 8: Quiz Result  [FB]
class QuizResultScreen extends StatefulWidget {
  const QuizResultScreen({super.key, this.data});

  final QuizResultData? data;

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen> {
  late final QuizResultData _d;

  @override
  void initState() {
    super.initState();
    _d = widget.data ??
        const QuizResultData(deckId: '1', score: 0, total: 0, wrong: []);
    final score = _d.score;
    // +1 star for every right answer (saved for the current kid)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppState.instance.addStars(score);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pct = _d.total == 0 ? 0.0 : _d.score / _d.total;
    final stars = pct >= 0.8 ? 3 : (pct >= 0.5 ? 2 : 1);

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result')),
      body: ScreenBody(child: ListView(
        padding: const EdgeInsets.all(Gap.m),
        children: [
          // 1. Mascot (confetti later)
          const ImagePlaceholder(label: 'Lingu the owl', height: 90),
          const SizedBox(height: Gap.m),

          // 2. Stars (1 to 3 based on score)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < 3; i++)
                Icon(i < stars ? Icons.star : Icons.star_border, size: 40),
            ],
          ),
          const SizedBox(height: Gap.s),

          // 3. Message + score
          Text(
            'Great job!',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: Gap.s),
          Text(
            '${_d.score} / ${_d.total}',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: Gap.s),

          // 4. Streak badge
          const Center(
            child: Chip(
              avatar: Icon(Icons.local_fire_department, size: 18),
              label: Text('+1 day streak!'),
            ),
          ),

          // 5. Words to practice (only wrong cards)
          const SectionTitle('Words to practice'),
          if (_d.wrong.isEmpty)
            const Text('No wrong cards. Well done!')
          else
            for (final card in _d.wrong)
              AppCard(
                title: card.word,
                subtitle: card.translations['UR'],
                leading: const Icon(Icons.image_outlined, size: 36),
              ),
          const SizedBox(height: Gap.m),

          // 6. RETRY WRONG CARDS / BACK TO DECK
          PrimaryButton(
            label: 'RETRY WRONG CARDS',
            onPressed: () {
              if (_d.wrong.isEmpty) {
                showInfo(context, 'No wrong cards to retry');
                return;
              }
              context.pushReplacement(
                '/deck/${_d.deckId}/quiz',
                extra: _d.wrong,
              );
            },
          ),
          const SizedBox(height: Gap.s),
          SecondaryButton(
            label: 'BACK TO DECK',
            onPressed: () {
              context.go('/home');
              context.push('/deck/${_d.deckId}');
            },
          ),
        ],
      )),
    );
  }
}