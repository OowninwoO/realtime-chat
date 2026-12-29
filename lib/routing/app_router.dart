import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:realtime_chat/models/room/room.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/screens/home/home_screen.dart';
import 'package:realtime_chat/screens/login/login_screen.dart';
import 'package:realtime_chat/screens/main_screen.dart';
import 'package:realtime_chat/screens/room/room_list_screen.dart';
import 'package:realtime_chat/screens/room/room_screen.dart';
import 'package:realtime_chat/screens/splash_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    redirect: (context, state) {
      final userState = ref.read(userMeProvider);
      final isOnSplash = state.matchedLocation == '/splash';
      final isOnLogin = state.matchedLocation == '/login';

      if (userState.isLoading) {
        return isOnSplash ? null : '/splash';
      }

      if (userState.hasError || userState.value == null) {
        return isOnLogin ? null : '/login';
      }

      return isOnSplash || isOnLogin ? '/home' : null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/room-list',
                builder: (context, state) => const RoomListScreen(),
                routes: [
                  GoRoute(
                    path: ':roomId',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) {
                      final room = state.extra as Room;

                      return RoomScreen(room: room);
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );

  ref.listen(userMeProvider, (_, _) => router.refresh());
  ref.onDispose(router.dispose);
  return router;
});
