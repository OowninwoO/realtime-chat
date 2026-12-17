import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:realtime_chat/models/room/room.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/screens/home/home_screen.dart';
import 'package:realtime_chat/screens/login/login_screen.dart';
import 'package:realtime_chat/screens/room/room_list_screen.dart';
import 'package:realtime_chat/screens/room/room_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      final loggedIn = ref.read(userMeProvider) != null;
      final isOnLogin = state.matchedLocation == '/login';

      if (!loggedIn) {
        return isOnLogin ? null : '/login';
      }

      return isOnLogin ? '/home' : null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/room-list',
        builder: (context, state) => const RoomListScreen(),
      ),
      GoRoute(
        path: '/room',
        builder: (context, state) {
          final room = state.extra as Room;

          return RoomScreen(room: room);
        },
      ),
    ],
  );

  ref.listen(userMeProvider, (_, _) => router.refresh());
  ref.onDispose(router.dispose);
  return router;
});
