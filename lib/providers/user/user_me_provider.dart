import 'package:flutter_riverpod/flutter_riverpod.dart';

final userMeProvider = NotifierProvider<UserMeNotifier, int?>(
  UserMeNotifier.new,
);

class UserMeNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void login(int userId) {
    state = userId;
  }

  void logout() {
    state = null;
  }
}
