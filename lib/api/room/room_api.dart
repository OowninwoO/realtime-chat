import 'package:dio/dio.dart';
import 'package:realtime_chat/models/room/room.dart';

class RoomApi {
  final Dio dio;

  RoomApi(this.dio);

  Future<Room> createRoom() async {
    final response = await dio.post<Map<String, dynamic>>('/api/rooms');
    final data = response.data;
    if (data == null) {
      throw const FormatException('방 생성 응답이 비어 있습니다.');
    }

    return Room.fromJson(data);
  }
}
