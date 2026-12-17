import 'package:go_router/go_router.dart';

import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/history/history_page.dart';
import '../../presentation/pages/settings/settings_page.dart';
import '../../presentation/pages/navigation_page.dart';

part 'route_name.dart';

part 'route_path.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: RoutePath.home,
    routes: [
      // /// Splash
      // GoRoute(
      //   name: RouteName.splash,
      //   path: RoutePath.splash,
      //   builder: (context, state) => const SplashPage(),
      // ),

      /// Main Routes
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return NavigationPage(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteName.home,
                path: RoutePath.home,
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteName.history,
                path: RoutePath.history,
                builder: (context, state) => const HistoryPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteName.settings,
                path: RoutePath.settings,
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
