import 'package:dio/dio.dart';
import 'package:realtime_chat/api/dio_client.dart';

class AuthApi {
  static Future<dynamic> login() async {
    final response = await dioClient.post(
      '/api/auth/login',
      options: Options(extra: {'caller': 'AuthApi.login'}),
    );

    return response.data;
  }
}
