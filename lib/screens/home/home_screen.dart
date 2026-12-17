import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userMeProvider);
    if (userId == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: Text(userId.toString())),
      body: Center(
        child: ElevatedButton(
          onPressed: () => ref.read(userMeProvider.notifier).logout(),
          child: const Text('로그아웃'),
        ),
      ),
    );
  }
}
