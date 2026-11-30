import 'package:flutter/material.dart';
import 'sample_data.dart';

/// App-wide data kept in memory (kids and settings).
/// Decks and words live in decks_notifier.dart (Riverpod).
/// Screens listen to this one with ListenableBuilder. Firebase replaces it later.
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  // ---------- Account ----------
  String parentEmail = 'parent@email.com';

  // ---------- Kids ----------
  final List<KidProfile> kids = List.of(sampleKids);
  int currentKidIndex = 0;

  KidProfile get currentKid {
    if (kids.isEmpty) return const KidProfile(name: 'Kid', stars: 0);
    return kids[currentKidIndex.clamp(0, kids.length - 1)];
  }

  void selectKid(int i) {
    currentKidIndex = i;
    notifyListeners();
  }

  void addKid(String name) {
    kids.add(KidProfile(name: name, stars: 0));
    notifyListeners();
  }

  void renameKid(int i, String name) {
    kids[i] = kids[i].copyWith(name: name);
    notifyListeners();
  }

  void deleteKid(int i) {
    kids.removeAt(i);
    if (currentKidIndex >= kids.length) currentKidIndex = 0;
    notifyListeners();
  }

  void addStars(int n) {
    if (kids.isEmpty) return;
    final i = currentKidIndex.clamp(0, kids.length - 1);
    kids[i] = kids[i].copyWith(stars: kids[i].stars + n);
    notifyListeners();
  }

  // ---------- Settings (Parent Zone) ----------
  bool dailyReminder = true;
  TimeOfDay reminderTime = const TimeOfDay(hour: 9, minute: 0);
  int dailyGoal = 20;
  int cardsToday = 12;
  String learnLanguage = 'English';
  Set<String> meanings = {'UR', 'AR', 'FR'};
  String ttsSpeed = 'Slow';

  void cardDone() {
    cardsToday++;
    notifyListeners();
  }

  /// Change a setting and refresh screens: s.changed(() => s.dailyGoal = 30);
  void changed(VoidCallback change) {
    change();
    notifyListeners();
  }
}