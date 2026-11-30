import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/sample_data.dart';
import '../../app/spacing.dart';

/// One deck row on Home (picture, name, cards, due badge, lock for ready decks).
class DeckTile extends StatelessWidget {
  const DeckTile({super.key, required this.deck});

  final Deck deck;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.image_outlined, size: 36),
        title: Text(
          deck.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${deck.totalCards} cards'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Badge(label: Text('${deck.dueCards}')),
            const SizedBox(width: Gap.s),
            if (deck.isLocked) const Icon(Icons.lock_outline),
          ],
        ),
        onTap: () => context.push('/deck/${deck.id}'),
      ),
    );
  }
}