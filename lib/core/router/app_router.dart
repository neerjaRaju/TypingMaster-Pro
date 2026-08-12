import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/screens/dashboard_home_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_shell.dart';
import '../../features/english_typing/presentation/screens/english_typing_screen.dart';

/// Central route table.
///
/// Every route lives inside a single [ShellRoute] so [DashboardShell]'s
/// nav rail persists across navigation. Add new module routes as
/// siblings here, and register the module + route pairing in
/// `DashboardModule.all` (features/dashboard/domain) so it shows up in
/// the rail and launcher grid automatically.
class AppRouter {
  AppRouter._();

  static const String home = '/';
  static const String englishTyping = '/english-typing';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      ShellRoute(
        builder: (context, state, child) => DashboardShell(child: child),
        routes: [
          GoRoute(
            path: home,
            name: 'home',
            builder: (context, state) => const DashboardHomeScreen(),
          ),
          GoRoute(
            path: englishTyping,
            name: 'englishTyping',
            builder: (context, state) => const EnglishTypingScreen(),
          ),
        ],
      ),
    ],
  );
}
