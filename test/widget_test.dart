import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:realtime_chat/main.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';

void main() {
  testWidgets('로그아웃 상태에서는 Google 로그인 화면이 표시된다', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          userMeProvider.overrideWith((ref) => Stream<User?>.value(null)),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Google로 로그인'), findsOneWidget);
    expect(find.text('채팅방'), findsNothing);
  });
}
