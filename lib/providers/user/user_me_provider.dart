import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/api/auth/auth_api.dart';
import 'package:realtime_chat/models/user/user.dart';
import 'package:realtime_chat/services/auth_service.dart';

final userMeProvider = AsyncNotifierProvider<UserMeNotifier, User?>(
  UserMeNotifier.new,
);

class UserMeNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    if (AuthService.currentUser == null) return null;

    return _login();
  }

  Future<void> signInWithGoogle() async {
    await AuthService.signInWithGoogle();
    state = AsyncData(await _login());
  }

  Future<User> _login() async {
    final res = await AuthApi.login();
    return User.fromJson(res['data']);
  }

  Future<void> signOut() async {
    await AuthService.signOut();
    state = const AsyncData(null);
  }
}
