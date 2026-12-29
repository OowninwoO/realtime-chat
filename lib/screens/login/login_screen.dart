import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool _busy = false;

  Future<void> _login() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await signInWithGoogle();
    } catch (e) {
      if (!mounted) return;
      if (e is GoogleSignInException &&
          e.code == GoogleSignInExceptionCode.canceled)
        return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Google 로그인에 실패했어요. 다시 시도해 주세요.')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(userMeProvider);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: session.isLoading || session.value != null
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.forum_rounded, size: 48),
                    const SizedBox(height: 12),
                    Text(
                      'Realtime Chat',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 32),
                    if (session.hasError)
                      TextButton(
                        onPressed: () => ref.invalidate(userMeProvider),
                        child: const Text('로그인 상태 다시 확인'),
                      )
                    else
                      FilledButton(
                        onPressed: _busy ? null : _login,
                        child: Text(_busy ? '로그인 중…' : 'Google로 로그인'),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
