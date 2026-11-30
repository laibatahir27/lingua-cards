import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/sample_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';
import '../../app/spacing.dart';

/// Screen 9: Review Schedule (Today's Missions)  [NOTIF] [FB]
class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Today's Missions"),
          // 1. Tabs
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Today'),
              Tab(text: 'Tomorrow'),
              Tab(text: 'This week'),
            ],
          ),
        ),
        // Fake data: all three tabs show the same list for now.
        body: ScreenBody(child: const TabBarView(
          children: [_MissionsTab(), _MissionsTab(), _MissionsTab()],
        )),
        bottomNavigationBar: const AppBottomNav(currentIndex: 1),
      ),
    );
  }
}

class _MissionsTab extends StatelessWidget {
  const _MissionsTab();

  @override
  Widget build(BuildContext context) {
    final barColor = Theme.of(context).colorScheme.primary;

    return ListView(
      padding: const EdgeInsets.all(Gap.m),
      children: [
        // 2. Total cards due today
        Text(
          'Today - 18 cards due',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: Gap.s),

        // 3. Mission cards: time, deck, number of cards, bell
        for (final m in sampleMissions)
          Card(
            child: ListTile(
              leading: Text(
                m.time,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              title: Text(m.deckName),
              subtitle: Text('${m.cards} cards'),
              trailing: const Icon(Icons.notifications_none),
              onTap: () => context.push('/deck/${m.deckId}'),
            ),
          ),

        // 4. Next 7 days: bar chart of due cards
        const SectionTitle('Next 7 days'),
        SizedBox(
          height: 170,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final d in weekDue)
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('${d.$2}'),
                      const SizedBox(height: Gap.s),
                      Container(
                        height: d.$2 * 6.0,
                        margin: const EdgeInsets.symmetric(horizontal: Gap.s),
                        color: barColor,
                      ),
                      const SizedBox(height: Gap.s),
                      Text(d.$1),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}