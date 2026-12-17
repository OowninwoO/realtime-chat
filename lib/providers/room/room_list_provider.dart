import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/api/room/room_api.dart';
import 'package:realtime_chat/models/room/room.dart';

final roomListProvider =
    AsyncNotifierProvider.autoDispose<RoomListNotifier, List<Room>>(
      RoomListNotifier.new,
    );

class RoomListNotifier extends AsyncNotifier<List<Room>> {
  @override
  Future<List<Room>> build() => RoomApi.getRooms();

  Future<Room> createRoom() async {
    final room = await RoomApi.createRoom();
    ref.invalidateSelf();
    return room;
  }
}
