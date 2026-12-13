import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:realtime_chat/main.dart';

void main() {
  testWidgets('앱을 시작하면 채팅 홈 화면이 표시된다', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await tester.pumpAndSettle();

    expect(find.text('채팅'), findsOneWidget);
    expect(find.text('채팅방 목록'), findsOneWidget);
  });
}
