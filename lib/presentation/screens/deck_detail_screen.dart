import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/spacing.dart';
import '../../data/decks_notifier.dart';
import '../widgets/dialogs.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/language_chips.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

/// Screen 4: Deck Detail  [FB] [HW]
/// Receives the deck id from the route (/deck/:id) and finds THAT deck.
class DeckDetailScreen extends ConsumerStatefulWidget {
  const DeckDetailScreen({super.key, required this.deckId});

  final String deckId;

  @override
  ConsumerState<DeckDetailScreen> createState() => _DeckDetailScreenState();
}

class _DeckDetailScreenState extends ConsumerState<DeckDetailScreen> {
  String _lang = 'UR';

  @override
  Widget build(BuildContext context) {
    final deck = ref.watch(deckProvider(widget.deckId));

    if (deck == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Deck')),
        body: ScreenBody(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(Gap.l),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Deck not found',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: Gap.l),
                  PrimaryButton(
                    label: 'BACK TO HOME',
                    onPressed: () => context.go('/home'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final words = ref.watch(deckWordsProvider(deck.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(deck.name),
        actions: [
          // Ready decks are locked; only My Decks can be edited.
          if (!deck.isLocked)
            IconButton(
              tooltip: 'Edit deck',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push('/deck/${deck.id}/edit'),
            ),
        ],
      ),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            // 1. "Ready deck" lock tag
            if (deck.isLocked)
              const Align(
                alignment: Alignment.centerLeft,
                child: Chip(
                  avatar: Icon(Icons.lock_outline, size: 18),
                  label: Text('Ready deck'),
                ),
              ),
            const SizedBox(height: Gap.s),

            // 2. Stats: Total, Due, Learned
            Row(
              children: [
                _StatPill(value: '${deck.totalCards}', label: 'Total'),
                const SizedBox(width: Gap.s),
                _StatPill(value: '${deck.dueCards}', label: 'Due'),
                const SizedBox(width: Gap.s),
                _StatPill(
                  value: deck.isLocked ? '20' : '0',
                  label: 'Learned',
                ),
              ],
            ),
            const SizedBox(height: Gap.m),

            // 3. STUDY and QUIZ buttons
            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    label: 'STUDY',
                    onPressed: () => context.push('/deck/${deck.id}/study'),
                  ),
                ),
                const SizedBox(width: Gap.m),
                Expanded(
                  child: SecondaryButton(
                    label: 'QUIZ',
                    onPressed: () => context.push('/deck/${deck.id}/quiz'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Gap.m),

            // 4. Language chips
            LanguageChips(
              selected: _lang,
              onSelected: (code) => setState(() => _lang = code),
            ),

            // 5. Card grid
            const SectionTitle('Cards'),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: Gap.m,
              mainAxisSpacing: Gap.m,
              childAspectRatio: 1.2,
              children: [
                for (var i = 0; i < words.length; i++)
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () =>
                          showInfo(context, 'Text-to-speech comes in a later lab'),
                      onLongPress: deck.isLocked
                          ? null
                          : () async {
                              final ok = await askConfirm(
                                context,
                                title: 'Delete "${words[i].word}"?',
                                confirmLabel: 'Delete',
                              );
                              if (ok) {
                                ref
                                    .read(wordsProvider.notifier)
                                    .removeAt(deck.id, i);
                              }
                            },
                      child: Padding(
                        padding: const EdgeInsets.all(Gap.s),
                        child: Column(
                          children: [
                            const Expanded(
                              child: SizedBox(
                                width: double.infinity,
                                child: ImagePlaceholder(),
                              ),
                            ),
                            const SizedBox(height: Gap.s),
                            Text(
                              words[i].word,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(words[i].translations[_lang] ?? '-'),
                          ],
                        ),
                      ),
                    ),
                  ),

                // 6. + Add word card (only in My Decks)
                if (!deck.isLocked)
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => context.push('/deck/${deck.id}/add-word'),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add, size: 32),
                          SizedBox(height: Gap.s),
                          Text('Add word'),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            if (!deck.isLocked && words.isNotEmpty) ...[
              const SizedBox(height: Gap.m),
              Text(
                'Long-press a word to delete it',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: Gap.m),
          child: Column(
            children: [
              Text(
                value,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
