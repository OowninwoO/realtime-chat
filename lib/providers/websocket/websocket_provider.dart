import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realtime_chat/services/websocket/websocket_service.dart';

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
      debugPrint('연결 불가: ${state.name}');
      return;
    }

    state = WebSocketStatus.connecting;
    debugPrint('웹소켓 연결 시도');

    try {
      final stream = await _service.connect();
      _subscription = stream.listen(
        (Object? message) {
          debugPrint('메시지 수신: $message');
        },
        onError: (Object error) {
          debugPrint('수신 오류: $error');
          disconnect();
        },
        onDone: disconnect,
        cancelOnError: true,
      );
      state = WebSocketStatus.connected;
      debugPrint('웹소켓 연결 성공');
    } catch (error) {
      debugPrint('웹소켓 연결 실패: $error');
      await _cleanup();
      state = WebSocketStatus.disconnected;
    }
  }

  void sendMessage(String message) {
    if (state != WebSocketStatus.connected) {
      debugPrint('먼저 웹소켓에 연결해 주세요.');
      return;
    }

    try {
      _service.sendMessage(message);
    } catch (error) {
      debugPrint('전송 오류: $error');
    }
  }

  Future<void> disconnect() async {
    if (state != WebSocketStatus.connected) return;

    state = WebSocketStatus.disconnecting;
    await _cleanup();
    state = WebSocketStatus.disconnected;
    debugPrint('웹소켓 연결 종료');
  }

  Future<void> _cleanup() async {
    final subscription = _subscription;
    _subscription = null;

    try {
      await Future.wait<void>([?subscription?.cancel(), _service.disconnect()]);
    } catch (error) {
      debugPrint('연결 종료 오류: $error');
    }
  }
}
