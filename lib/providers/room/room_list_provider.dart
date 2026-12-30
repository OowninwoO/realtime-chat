import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/api/room/room_api.dart';
import 'package:realtime_chat/models/room/room.dart';

final roomListProvider =
    AsyncNotifierProvider.autoDispose<RoomListNotifier, List<Room>>(
      RoomListNotifier.new,
    );

class RoomListNotifier extends AsyncNotifier<List<Room>> {
  @override
  Future<List<Room>> build() async {
    final data = await RoomApi.getRooms();
    if (data is! List) {
      throw const FormatException('방 목록 응답이 올바르지 않습니다.');
    }

    return data
        .map((item) => Room.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Room> createRoom() async {
    final data = await RoomApi.createRoom();
    if (data is! Map<String, dynamic>) {
      throw const FormatException('방 생성 응답이 올바르지 않습니다.');
    }

    final room = Room.fromJson(data);
    ref.invalidateSelf();
    return room;
  }
}
