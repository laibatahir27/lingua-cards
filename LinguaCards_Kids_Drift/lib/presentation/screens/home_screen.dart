import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/spacing.dart';
import '../../data/app_state.dart';
import '../../data/decks_notifier.dart';
import '../../data/sample_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/deck_states.dart';
import '../widgets/deck_tile.dart';
import '../widgets/dialogs.dart';
import '../widgets/screen_body.dart';

/// Screen 2: Home (Ready Decks | My Decks)  [FB]
/// The deck list comes from decksProvider (ref.watch), so Home redraws by
/// itself when a deck is added, edited or deleted.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decks = ref.watch(decksProvider); // rebuilds when the list changes
    final readyDecks = decks.where((d) => d.isLocked).toList();
    final myDecks = decks.where((d) => !d.isLocked).toList();
    final due = decks.fold<int>(0, (sum, d) => sum + d.dueCards);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: ScreenBody(
          // Kid name, stars and daily goal still come from AppState.
          child: ListenableBuilder(
            listenable: AppState.instance,
            builder: (context, _) {
              final s = AppState.instance;
              return Column(
                children: [
                  // 1. Kid avatar, greeting and stars
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                        Gap.m, Gap.m, Gap.m, Gap.s),
                    child: Row(
                      children: [
                        const Text('🦉', style: TextStyle(fontSize: 42)),
                        const SizedBox(width: Gap.m),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi ${s.currentKid.name}!',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const Text("Let's learn today"),
                            ],
                          ),
                        ),
                        Chip(
                          avatar: const Icon(Icons.star, size: 18),
                          label: Text('${s.currentKid.stars}'),
                        ),

                      ],
                    ),
                  ),

                  // 2. Tabs
                  const TabBar(
                    tabs: [Tab(text: 'Ready Decks'), Tab(text: 'My Decks')],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _ReadyDecksTab(decks: readyDecks, due: due),
                        _MyDecksTab(decks: myDecks),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        bottomNavigationBar: const AppBottomNav(currentIndex: 0),
      ),
    );
  }
}

class _ReadyDecksTab extends StatelessWidget {
  const _ReadyDecksTab({required this.decks, required this.due});

  final List<Deck> decks;
  final int due;

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    final progress = (s.cardsToday / s.dailyGoal).clamp(0.0, 1.0).toDouble();

    return ListView(
      padding: const EdgeInsets.all(Gap.m),
      children: [
        // 3. Due today banner
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Gap.m),
            child: Text(
              'Due today: $due cards',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: Gap.s),

        // 4. Deck cards
        for (final deck in decks) DeckTile(deck: deck),
        const SizedBox(height: Gap.m),

        // 5. Daily goal progress bar
        Text('Daily goal: ${s.cardsToday} / ${s.dailyGoal} cards'),
        const SizedBox(height: Gap.s),
        LinearProgressIndicator(value: progress),
        const SizedBox(height: Gap.s),
      ],
    );
  }
}

/// My Decks: search box, swipe left to delete (with confirmation and Undo).
class _MyDecksTab extends ConsumerStatefulWidget {
  const _MyDecksTab({required this.decks});

  final List<Deck> decks;

  @override
  ConsumerState<_MyDecksTab> createState() => _MyDecksTabState();
}

class _MyDecksTabState extends ConsumerState<_MyDecksTab> {
  String _query = '';

  void _deleteDeck(Deck deck) {
    final notifier = ref.read(decksProvider.notifier);
    final index = notifier.remove(deck.id);
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('"${deck.name}" deleted'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => notifier.restore(deck, index),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final loadStatus = ref.watch(decksLoadStatusProvider);
    final q = _query.trim().toLowerCase();
    final shown = widget.decks
        .where((d) => d.name.toLowerCase().contains(q))
        .toList();

    return Column(
      children: [
        // Search + add button
        Padding(
          padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.s, 0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    hintText: 'Search my decks',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              IconButton(
                tooltip: 'New deck',
                onPressed: () => context.push('/deck/create'),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        Expanded(
          child: loadStatus.isLoading
              ? const Center(child: CircularProgressIndicator())
              : loadStatus.hasError
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(Gap.l),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Could not load your decks.'),
                            const SizedBox(height: Gap.s),
                            Text(
                              loadStatus.error.toString(),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: Gap.m),
                            FilledButton.icon(
                              onPressed: () => ref.read(decksProvider.notifier).reload(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
              : widget.decks.isEmpty
                  ? const DecksEmptyView()
              : shown.isEmpty
                  ? Center(child: Text('No deck matches "$_query"'))
                  : ListView(
                      padding: const EdgeInsets.all(Gap.m),
                      children: [
                        for (final deck in shown)
                          Dismissible(
                            key: ValueKey(deck.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Gap.l),
                              color: scheme.errorContainer,
                              child: Icon(
                                Icons.delete_outline,
                                color: scheme.onErrorContainer,
                              ),
                            ),
                            confirmDismiss: (_) => askConfirm(
                              context,
                              title: 'Delete "${deck.name}"?',
                              confirmLabel: 'Delete',
                            ),
                            onDismissed: (_) => _deleteDeck(deck),
                            child: DeckTile(deck: deck),
                          ),
                        const SizedBox(height: Gap.s),
                        Text(
                          'Swipe a deck left to delete it',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
        ),
      ],
    );
  }
}
