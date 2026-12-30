import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/utils/logger_util.dart';
import 'package:realtime_chat/utils/toast_util.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Future<void> _signOut() async {
    try {
      await ref.read(userMeProvider.notifier).signOut();
    } catch (e) {
      LoggerUtil.e('로그아웃 실패', error: e);
      ToastUtil.error('로그아웃 처리 중 오류가 발생했어요.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userMeProvider).value;
    if (user == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: const Text('홈')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(user.displayName ?? '익명'),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: _signOut, child: const Text('로그아웃')),
          ],
        ),
      ),
    );
  }
}
