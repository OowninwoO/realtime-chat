import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/utils/logger_util.dart';
import 'package:realtime_chat/utils/toast_util.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _signOut(WidgetRef ref) async {
    try {
      await ref.read(userMeProvider.notifier).signOut();
    } catch (e) {
      LoggerUtil.e('로그아웃 실패', error: e);
      ToastUtil.error('로그아웃 처리 중 오류가 발생했어요.');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userMeProvider).value;
    if (user == null) return const SizedBox.shrink();
    final displayName = user.displayName;
    final email = user.email;

    return Scaffold(
      appBar: AppBar(title: const Text('홈')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(displayName ?? email ?? 'Google 사용자'),
            if (displayName != null && email != null) Text(email),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => _signOut(ref),
              child: const Text('로그아웃'),
            ),
          ],
        ),
      ),
    );
  }
}
