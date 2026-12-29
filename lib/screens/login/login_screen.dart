import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/utils/toast_util.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Future<void> _login() async {
    final overlay = context.loaderOverlay;
    if (overlay.visible) return;

    overlay.show();

    try {
      await signInWithGoogle();
    } catch (e) {
      if (e is GoogleSignInException &&
          e.code == GoogleSignInExceptionCode.canceled) {
        return;
      }
      ToastUtil.error('Google 로그인에 실패했어요. 다시 시도해 주세요.');
    } finally {
      overlay.hide();
    }
  }

  @override
  Widget build(BuildContext context) {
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
              FilledButton(onPressed: _login, child: const Text('Google로 로그인')),
            ],
          ),
        ),
      ),
    );
  }
}
