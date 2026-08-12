import 'package:go_router/go_router.dart';

import '../../features/english_typing/presentation/screens/english_typing_screen.dart';

/// Central route table.
///
/// As modules land (Dashboard, Hindi Typing, Stenography, Reports, ...)
/// add their routes here rather than nesting navigators ad hoc, so the
/// whole app's navigation stays inspectable from one file.
class AppRouter {
  AppRouter._();

  static const String englishTyping = '/english-typing';

  static final GoRouter router = GoRouter(
    initialLocation: englishTyping,
    routes: [
      GoRoute(
        path: englishTyping,
        name: 'englishTyping',
        builder: (context, state) => const EnglishTypingScreen(),
      ),
    ],
  );
}
