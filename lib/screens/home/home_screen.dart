import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/api/dio_client.dart';
import 'package:realtime_chat/api/room/room_api.dart';
import 'package:realtime_chat/providers/websocket/websocket_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(webSocketProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('웹소켓 테스트')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: notifier.connect,
              child: const Text('연결'),
            ),
            ElevatedButton(
              onPressed: () => notifier.sendMessage('안녕하세요'),
              child: const Text('메시지 전송'),
            ),
            ElevatedButton(
              onPressed: notifier.disconnect,
              child: const Text('연결 종료'),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  await RoomApi(dioClient).createRoom();
                } catch (error) {
                  debugPrint('방 생성 실패: $error');
                }
              },
              child: const Text('방 생성'),
            ),
          ],
        ),
      ),
    );
  }
}
