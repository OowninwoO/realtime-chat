import 'package:go_router/go_router.dart';
import 'package:realtime_chat/models/room/room.dart';
import 'package:realtime_chat/screens/home/home_screen.dart';
import 'package:realtime_chat/screens/room/room_list_screen.dart';
import 'package:realtime_chat/screens/room/room_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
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
