import 'package:go_router/go_router.dart';
import 'package:realtime_chat/screens/home/home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [GoRoute(path: '/', builder: (context, state) => const HomeScreen())],
);
