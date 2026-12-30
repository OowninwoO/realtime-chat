import 'package:dio/dio.dart';
import 'package:realtime_chat/api/dio_client.dart';

class RoomApi {
  static Future<dynamic> createRoom() async {
    final response = await dioClient.post(
      '/api/rooms',
      options: Options(extra: {'caller': 'RoomApi.createRoom'}),
    );

    return response.data;
  }

  static Future<dynamic> getRooms() async {
    final response = await dioClient.get(
      '/api/rooms',
      options: Options(extra: {'caller': 'RoomApi.getRooms'}),
    );

    return response.data;
  }
}
