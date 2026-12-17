import 'package:realtime_chat/api/dio_client.dart';
import 'package:realtime_chat/models/room/room.dart';

class RoomApi {
  static Future<Room> createRoom() async {
    final response = await dioClient.post<Map<String, dynamic>>('/api/rooms');
    final data = response.data;
    if (data == null) {
      throw const FormatException('방 생성 응답이 비어 있습니다.');
    }

    return Room.fromJson(data);
  }

  static Future<List<Room>> getRooms() async {
    final response = await dioClient.get<List<dynamic>>('/api/rooms');
    final data = response.data;
    if (data == null) {
      throw const FormatException('방 목록 응답이 비어 있습니다.');
    }

    return data
        .map((item) => Room.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
