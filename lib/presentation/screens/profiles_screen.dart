import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/app_state.dart';
import '../widgets/app_card.dart';
import '../widgets/dialogs.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/screen_body.dart';
import '../../app/spacing.dart';

/// Screen 1b: Who is learning?  [FB]
class ProfilesScreen extends StatelessWidget {
  const ProfilesScreen({super.key});

  Future<void> _addKid(BuildContext context) async {
    final name = await askText(context, title: 'Add kid', hint: 'Kid name');
    if (name != null && name.isNotEmpty) AppState.instance.addKid(name);
  }

  Future<void> _manageKid(BuildContext context, int i) async {
    final s = AppState.instance;
    final kidName = s.kids[i].name;
    final choice = await askChoice(
      context,
      title: kidName,
      options: ['Rename', if (s.kids.length > 1) 'Delete'],
    );
    if (choice == null || !context.mounted) return;

    if (choice == 'Rename') {
      final name = await askText(context, title: 'Rename kid', initial: kidName);
      if (name != null && name.isNotEmpty) s.renameKid(i, name);
    } else if (choice == 'Delete') {
      final ok = await askConfirm(
        context,
        title: 'Delete $kidName?',
        confirmLabel: 'Delete',
      );
      if (ok) s.deleteKid(i);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Empty app bar: gives a back button when opened from Settings.
      appBar: AppBar(scrolledUnderElevation: 0),
      body: ScreenBody(
        child: ListenableBuilder(
          listenable: AppState.instance,
          builder: (context, _) {
            final s = AppState.instance;
            return ListView(
              padding: const EdgeInsets.all(Gap.l),
              children: [
                // 1. Header with mascot and big question
                const ImagePlaceholder(label: 'Lingu the owl', height: 90),
                const SizedBox(height: Gap.m),
                Text(
                  'Who is learning?',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: Gap.s),
                const Text(
                  'Tap your picture to start',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Gap.l),

                // 2. One big avatar card per kid + 3. Add kid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: Gap.s,
                  mainAxisSpacing: Gap.s,
                  children: [
                    for (var i = 0; i < s.kids.length; i++)
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            s.selectKid(i);
                            context.go('/home');
                          },
                          onLongPress: () => _manageKid(context, i),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.account_circle, size: 56),
                              const SizedBox(height: Gap.s),
                              Text(
                                s.kids[i].name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text('Stars ${s.kids[i].stars}'),
                            ],
                          ),
                        ),
                      ),
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _addKid(context),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add, size: 40),
                            SizedBox(height: Gap.s),
                            Text('Add kid'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Gap.s),
                Text(
                  'Long-press a kid to rename or delete',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: Gap.m),

                // 4. Parent Zone (PIN needed)
                AppCard(
                  title: 'Parent Zone',
                  subtitle: 'Parents only: needs PIN',
                  leading: const Icon(Icons.lock_outline),
                  onTap: () => context.push('/settings'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}