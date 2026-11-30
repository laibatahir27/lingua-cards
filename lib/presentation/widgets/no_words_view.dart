import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'primary_button.dart';
import '../../app/spacing.dart';

/// Shown in Study / Quiz when a My Deck has no words yet.
class NoWordsView extends StatelessWidget {
  const NoWordsView({super.key, required this.deckId});

  final String deckId;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Gap.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No words in this deck yet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: Gap.s),
            const Text('Add a word first!'),
            const SizedBox(height: Gap.l),
            PrimaryButton(
              label: 'ADD WORD',
              onPressed: () => context.pushReplacement('/deck/$deckId/add-word'),
            ),
          ],
        ),
      ),
    );
  }
}