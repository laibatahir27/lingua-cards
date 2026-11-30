import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/app_state.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/dialogs.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';
import '../../app/spacing.dart';

/// Screen 10: Settings (Parent Zone)  [NOTIF] [FB]
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _unlocked = false; // becomes true when the math answer (12) is typed

  // Settings can only be changed after the PIN / math question is answered.
  void _guard(VoidCallback action) {
    if (!_unlocked) {
      showInfo(context, 'Answer the PIN question first');
      return;
    }
    action();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parent Zone')),
      body: ScreenBody(child: ListenableBuilder(
        listenable: AppState.instance,
        builder: (context, _) {
          final s = AppState.instance;
          return ListView(
            padding: const EdgeInsets.all(Gap.m),
            children: [
              // 1. PIN / math-question check
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Gap.m),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'PIN check first: 7 + 5 = ?',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: Gap.s),
                      TextField(
                        keyboardType: TextInputType.number,
                        onChanged: (v) =>
                            setState(() => _unlocked = v.trim() == '12'),
                        decoration: InputDecoration(
                          labelText: 'Answer',
                          helperText: _unlocked ? 'Unlocked' : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 2. Reminders
              const SectionTitle('REMINDERS'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Daily reminder'),
                      value: s.dailyReminder,
                      onChanged: (v) =>
                          _guard(() => s.changed(() => s.dailyReminder = v)),
                    ),
                    ListTile(
                      title: const Text('Reminder time'),
                      trailing: Text(s.reminderTime.format(context)),
                      onTap: () => _guard(() async {
                        final t = await showTimePicker(
                          context: context,
                          initialTime: s.reminderTime,
                        );
                        if (t != null) s.changed(() => s.reminderTime = t);
                      }),
                    ),
                  ],
                ),
              ),

              // 3. Learning
              const SectionTitle('LEARNING'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Daily goal (cards)'),
                      trailing: Text('${s.dailyGoal}'),
                      onTap: () => _guard(() async {
                        final v = await askText(
                          context,
                          title: 'Daily goal (cards)',
                          initial: '${s.dailyGoal}',
                          keyboardType: TextInputType.number,
                        );
                        final n = int.tryParse(v ?? '');
                        if (n != null && n > 0) {
                          s.changed(() => s.dailyGoal = n);
                        }
                      }),
                    ),
                    ListTile(
                      title: const Text('Learn language'),
                      trailing: Text(s.learnLanguage),
                      onTap: () => _guard(() async {
                        final v = await askChoice(
                          context,
                          title: 'Learn language',
                          options: const [
                            'English',
                            'Urdu',
                            'Arabic',
                            'French',
                            'Spanish',
                          ],
                          selected: s.learnLanguage,
                        );
                        if (v != null) s.changed(() => s.learnLanguage = v);
                      }),
                    ),
                    ListTile(
                      title: const Text('Meanings in'),
                      trailing: Text(s.meanings.join(' ')),
                      onTap: () => _guard(() async {
                        const options = ['UR', 'AR', 'FR', 'ES', 'HI'];
                        final v = await askMulti(
                          context,
                          title: 'Meanings in',
                          options: options,
                          selected: s.meanings,
                        );
                        if (v != null) {
                          s.changed(() => s.meanings =
                              options.where(v.contains).toSet());
                        }
                      }),
                    ),
                    ListTile(
                      title: const Text('Speech speed (TTS)'),
                      trailing: Text(s.ttsSpeed),
                      onTap: () => _guard(() async {
                        final v = await askChoice(
                          context,
                          title: 'Speech speed (TTS)',
                          options: const ['Slow', 'Normal', 'Fast'],
                          selected: s.ttsSpeed,
                        );
                        if (v != null) s.changed(() => s.ttsSpeed = v);
                      }),
                    ),
                  ],
                ),
              ),

              // 5. Kids
              const SectionTitle('KIDS'),
              Card(
                child: ListTile(
                  title: const Text('Manage kid profiles'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _guard(() => context.push('/profiles')),
                ),
              ),

              // 6. Account + LOG OUT
              const SectionTitle('ACCOUNT'),
              Card(child: ListTile(title: Text(s.parentEmail))),
              const SizedBox(height: Gap.m),
              PrimaryButton(
                label: 'LOG OUT',
                onPressed: () => context.go('/login'),
              ),
              const SizedBox(height: Gap.m),
            ],
          );
        },
      )),
      bottomNavigationBar: const AppBottomNav(currentIndex: 2),
    );
  }
}