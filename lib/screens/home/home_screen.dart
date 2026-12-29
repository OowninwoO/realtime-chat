import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userMeProvider).value;
    if (user == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: const Text('홈')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(user.displayName ?? user.email ?? 'Google 사용자'),
            if (user.displayName != null && user.email != null)
              Text(user.email!),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: signOut, child: const Text('로그아웃')),
          ],
        ),
      ),
    );
  }
}
