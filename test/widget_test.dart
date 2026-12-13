import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:realtime_chat/main.dart';

void main() {
  testWidgets('앱을 시작하면 웹소켓 테스트 화면이 표시된다', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await tester.pumpAndSettle();

    expect(find.text('웹소켓 테스트'), findsOneWidget);
    expect(find.text('연결'), findsOneWidget);
    expect(find.text('메시지 전송'), findsOneWidget);
    expect(find.text('연결 종료'), findsOneWidget);
  });
}
