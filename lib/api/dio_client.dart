import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:realtime_chat/utils/logger_util.dart';

final dioClient =
    Dio(
        BaseOptions(
          baseUrl: 'http://192.168.35.147:8080',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      )
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: _onRequest,
          onResponse: _onResponse,
          onError: _onError,
        ),
      );

void _onRequest(
  RequestOptions options,
  RequestInterceptorHandler handler,
) async {
  final caller = options.extra['caller'] ?? 'unknown';
  LoggerUtil.d('[REQ][$caller] ${options.method} ${options.uri.path}');

  final token = await FirebaseAuth.instance.currentUser?.getIdToken();
  if (token != null && token.isNotEmpty) {
    options.headers['Authorization'] = 'Bearer $token';
  }

  handler.next(options);
}

void _onResponse(
  Response<dynamic> response,
  ResponseInterceptorHandler handler,
) {
  final caller = response.requestOptions.extra['caller'] ?? 'unknown';
  LoggerUtil.d('[RES][$caller] ${response.statusCode}');

  handler.next(response);
}

void _onError(DioException error, ErrorInterceptorHandler handler) {
  final caller = error.requestOptions.extra['caller'] ?? 'unknown';
  LoggerUtil.e(
    '[ERR][$caller] ${error.response?.statusCode ?? error.type.name}',
  );

  handler.next(error);
}
