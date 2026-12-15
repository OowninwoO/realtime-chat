import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:realtime_chat/api/room/room_api.dart';
import 'package:realtime_chat/models/room/room.dart';

class RoomListScreen extends StatelessWidget {
  const RoomListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const rooms = <Room>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('채팅방 목록'),
        actions: [
          IconButton(
            tooltip: '방 생성',
            icon: const Icon(Icons.add),
            onPressed: () async {
              try {
                final room = await RoomApi.createRoom();
                context.push('/room', extra: room);
              } catch (error) {
                debugPrint('방 생성 실패: $error');
              }
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          final room = rooms[index];

          return ListTile(title: Text(room.name));
        },
      ),
    );
  }
}
