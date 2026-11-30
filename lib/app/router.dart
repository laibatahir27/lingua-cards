import 'package:go_router/go_router.dart';

import '../data/sample_data.dart';
import '../presentation/screens/login_screen.dart';
import '../presentation/screens/signup_screen.dart';
import '../presentation/screens/profiles_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/home_states_screen.dart';
import '../presentation/screens/deck_form_screen.dart';
import '../presentation/screens/deck_detail_screen.dart';
import '../presentation/screens/add_word_screen.dart';
import '../presentation/screens/study_screen.dart';
import '../presentation/screens/quiz_screen.dart';
import '../presentation/screens/quiz_result_screen.dart';
import '../presentation/screens/schedule_screen.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/widgets/deck_states.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    GoRoute(path: '/signup', builder: (_, __) => const SignupScreen()),
    GoRoute(path: '/profiles', builder: (_, __) => const ProfilesScreen()),
    GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),

    // Screen 12: Home states (loading / empty / error)
    GoRoute(
        path: '/home/loading',
        builder: (_, __) => const HomeStatesScreen(state: HomeViewState.loading)),
    GoRoute(
        path: '/home/empty',
        builder: (_, __) => const HomeStatesScreen(state: HomeViewState.empty)),
    GoRoute(
        path: '/home/error',
        builder: (_, __) => const HomeStatesScreen(state: HomeViewState.error)),

    // IMPORTANT: fixed paths must come BEFORE '/deck/:id'
    GoRoute(path: '/deck/create', builder: (_, __) => const DeckFormScreen()),
    GoRoute(
      path: '/deck/:id',
      builder: (_, state) =>
          DeckDetailScreen(deckId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/deck/:id/edit',
      builder: (_, state) => DeckFormScreen(
        isEdit: true,
        deckId: state.pathParameters['id'],
      ),
    ),
    GoRoute(
      path: '/deck/:id/add-word',
      builder: (_, state) =>
          AddWordScreen(deckId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/deck/:id/study',
      builder: (_, state) => StudyScreen(deckId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/deck/:id/quiz',
      builder: (_, state) => QuizScreen(
        deckId: state.pathParameters['id']!,
        words: state.extra as List<SampleCard>?,
      ),
    ),

    GoRoute(
      path: '/result',
      builder: (_, state) =>
          QuizResultScreen(data: state.extra as QuizResultData?),
    ),
    GoRoute(path: '/schedule', builder: (_, __) => const ScheduleScreen()),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
  ],
);