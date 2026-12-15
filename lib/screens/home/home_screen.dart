import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:realtime_chat/api/dio_client.dart';
import 'package:realtime_chat/api/room/room_api.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('홈')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              final room = await RoomApi(dioClient).createRoom();

              context.push('/room', extra: room);
            } catch (error) {
              debugPrint('방 생성 실패: $error');
            }
          },
          child: const Text('방 생성'),
        ),
      ),
    );
  }
}
