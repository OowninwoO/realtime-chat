import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/screens/home/widgets/login_dialog.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userMeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(userId?.toString() ?? 'Unknown')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () async {
                final id = await showDialog<int>(
                  context: context,
                  builder: (_) => const LoginDialog(),
                );
                if (id == null) return;

                ref.read(userMeProvider.notifier).login(id);
              },
              child: Text(userId == null ? '로그인' : '아이디 변경'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.push('/room-list'),
              child: const Text('채팅방 목록'),
            ),
          ],
        ),
      ),
    );
  }
}
