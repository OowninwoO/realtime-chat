import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:realtime_chat/firebase_options.dart';
import 'package:realtime_chat/routing/app_router.dart';
import 'package:realtime_chat/services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final options = DefaultFirebaseOptions.currentPlatform;
  await Firebase.initializeApp(options: options);
  await AuthService.initialize(clientId: options.iosClientId);
  runApp(ProviderScope(retry: (_, _) => null, child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GlobalLoaderOverlay(
      child: MaterialApp.router(
        title: 'Realtime Chat',
        debugShowCheckedModeBanner: false,
        routerConfig: ref.watch(appRouterProvider),
      ),
    );
  }
}
