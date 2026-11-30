import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/deck_states.dart';
import '../widgets/screen_body.dart';

/// Screen 12: Home screen states (Loading / Empty / Error)
class HomeStatesScreen extends StatelessWidget {
  const HomeStatesScreen({super.key, required this.state});

  final HomeViewState state;

  @override
  Widget build(BuildContext context) {
    final Widget body;
    switch (state) {
      case HomeViewState.loading:
        body = const DecksLoadingView();
      case HomeViewState.empty:
        body = const DecksEmptyView();
      case HomeViewState.error:
        body = const DecksErrorView();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My Decks')),
      body: ScreenBody(child: body),
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
    );
  }
}