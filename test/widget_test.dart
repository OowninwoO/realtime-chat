import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:realtime_chat/main.dart';
import 'package:realtime_chat/providers/user/user_me_provider.dart';
import 'package:realtime_chat/screens/splash_screen.dart';

void main() {
  testWidgets('인증 확인 중에는 스플래시를 표시하고 로그아웃 상태면 로그인 화면으로 이동한다', (tester) async {
    final session = StreamController<User?>();
    addTearDown(session.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [userMeProvider.overrideWith((ref) => session.stream)],
        child: const MyApp(),
      ),
    );
    await tester.pump();
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Google로 로그인'), findsNothing);

    session.add(null);
    await tester.pumpAndSettle();

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('Google로 로그인'), findsOneWidget);
    expect(find.text('채팅방'), findsNothing);
  });
}
