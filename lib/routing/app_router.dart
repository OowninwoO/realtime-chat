import 'package:go_router/go_router.dart';
import 'package:realtime_chat/models/room/room.dart';
import 'package:realtime_chat/screens/home/home_screen.dart';
import 'package:realtime_chat/screens/room/room_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/room',
      builder: (context, state) {
        final room = state.extra as Room;

        return RoomScreen(room: room);
      },
    ),
  ],
);
