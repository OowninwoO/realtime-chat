import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/services/websocket/websocket_service.dart';
import 'package:realtime_chat/utils/logger_util.dart';

enum WebSocketStatus { disconnected, connecting, connected, disconnecting }

final webSocketProvider =
    NotifierProvider.autoDispose<WebSocketNotifier, WebSocketStatus>(
      WebSocketNotifier.new,
    );

class WebSocketNotifier extends Notifier<WebSocketStatus> {
  final WebSocketService _service = WebSocketService();

  StreamSubscription<Object?>? _subscription;

  @override
  WebSocketStatus build() {
    ref.onDispose(() {
      _cleanup();
    });
    return WebSocketStatus.disconnected;
  }

  Future<void> connect() async {
    if (state != WebSocketStatus.disconnected) {
      LoggerUtil.w('연결 불가: ${state.name}');
      return;
    }

    state = WebSocketStatus.connecting;
    LoggerUtil.i('웹소켓 연결 시도');

    try {
      final stream = await _service.connect();
      _subscription = stream.listen(
        (Object? message) {
          LoggerUtil.d('메시지 수신: $message');
        },
        onError: (Object error) {
          LoggerUtil.e('수신 오류', error: error);
          disconnect();
        },
        onDone: disconnect,
        cancelOnError: true,
      );
      state = WebSocketStatus.connected;
      LoggerUtil.i('웹소켓 연결 성공');
    } catch (e) {
      LoggerUtil.e('웹소켓 연결 실패', error: e);
      await _cleanup();
      state = WebSocketStatus.disconnected;
    }
  }

  void sendMessage(String message) {
    if (state != WebSocketStatus.connected) {
      LoggerUtil.w('먼저 웹소켓에 연결해 주세요.');
      return;
    }

    try {
      _service.sendMessage(message);
    } catch (e) {
      LoggerUtil.e('전송 오류', error: e);
    }
  }

  Future<void> disconnect() async {
    if (state != WebSocketStatus.connected) return;

    state = WebSocketStatus.disconnecting;
    await _cleanup();
    state = WebSocketStatus.disconnected;
    LoggerUtil.i('웹소켓 연결 종료');
  }

  Future<void> _cleanup() async {
    final subscription = _subscription;
    _subscription = null;

    try {
      await Future.wait<void>([?subscription?.cancel(), _service.disconnect()]);
    } catch (e) {
      LoggerUtil.e('연결 종료 오류', error: e);
    }
  }
}
