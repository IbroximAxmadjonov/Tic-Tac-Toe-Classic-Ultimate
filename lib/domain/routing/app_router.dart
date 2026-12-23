import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/manager/home_finish_cubit/home_finish_cubit.dart';
import '../../presentation/manager/home_playing_bloc/home_playing_bloc.dart';
import '../../presentation/pages/history/history_page.dart';
import '../../presentation/pages/home/home_finish_page.dart';
import '../../presentation/pages/home/home_playing_page.dart';
import '../../presentation/pages/home/home_setup_page.dart';
import '../../presentation/pages/navigation_page.dart';
import '../../presentation/pages/settings/settings_page.dart';
import '../../service_locator.dart';
import '../entities/entities.dart';

part 'route_name.dart';
part 'route_path.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: RoutePath.setupGame,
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
                name: RouteName.setupGame,
                path: RoutePath.setupGame,
                builder: (context, state) => HomeSetupPage(),
                routes: [
                  GoRoute(
                    name: RouteName.playingGame,
                    path: RoutePath.playingGame,
                    builder: (context, state) {
                      if(state.extra == null){
                        return HomeSetupPage();
                      }
                      final config = state.extra as GameConfigEntity;
                      return BlocProvider(
                        key: state.pageKey,
                        create: (_) {
                          return HomePlayingBloc(
                            gameConfig: config,
                            ruleBasedBot: sl(),
                          )..add(StartHomePlayingEvent());
                        },
                        child: HomePlayingPage(),
                      );
                    },
                    routes: [
                      GoRoute(
                        name: RouteName.finishGame,
                        path: RoutePath.finishGame,
                        builder: (context, state) {
                          if(state.extra == null){
                            return HomeSetupPage();
                          }
                          final config = state.extra as FinishGameConfigEntity;
                          return BlocProvider(
                            create: (_) {
                              return HomeFinishCubit(
                                config: config,
                                mainRepository: sl(),
                              )..createSession();
                            },
                            child: HomeFinishPage(),
                          );
                        },
                      ),
                    ],
                  ),
                ],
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
