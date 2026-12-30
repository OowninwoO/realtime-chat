import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/utils/toast_util.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  Future<void> _login(BuildContext context, WidgetRef ref) async {
    final overlay = context.loaderOverlay;
    if (overlay.visible) return;

    overlay.show();

    try {
      await ref.read(userMeProvider.notifier).signInWithGoogle();
    } catch (e) {
      ToastUtil.error('Google 로그인에 실패했어요. 다시 시도해 주세요.');
    } finally {
      overlay.hide();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.forum_rounded),
              const SizedBox(height: 12),
              const Text('Realtime Chat'),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => _login(context, ref),
                child: const Text('Google로 로그인'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
