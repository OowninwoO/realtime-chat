import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:realtime_chat/providers/room/room_list_provider.dart';
import 'package:realtime_chat/utils/logger_util.dart';

class RoomListScreen extends ConsumerWidget {
  const RoomListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roomList = ref.watch(roomListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('채팅방 목록'),
        actions: [
          IconButton(
            tooltip: '방 생성',
            icon: const Icon(Icons.add),
            onPressed: () async {
              try {
                final room = await ref
                    .read(roomListProvider.notifier)
                    .createRoom();
                context.push('/room-list/${room.id}', extra: room);
              } catch (e) {
                LoggerUtil.e('방 생성 실패', error: e);
              }
            },
          ),
        ],
      ),
      body: roomList.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) {
          return Center(
            child: TextButton(
              onPressed: () => ref.invalidate(roomListProvider),
              child: const Text('채팅방 목록을 불러오지 못했습니다. 다시 시도'),
            ),
          );
        },
        data: (rooms) {
          if (rooms.isEmpty) {
            return const Center(child: Text('아직 채팅방이 없습니다.'));
          }

          return ListView.builder(
            itemCount: rooms.length,
            itemBuilder: (context, index) {
              final room = rooms[index];

              return ListTile(
                title: Text(room.name),
                onTap: () => context.push('/room-list/${room.id}', extra: room),
              );
            },
          );
        },
      ),
    );
  }
}
