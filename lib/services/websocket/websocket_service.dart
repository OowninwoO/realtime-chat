import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  static final Uri _endpoint = Uri.parse('ws://192.168.35.147:8080/ws');

  WebSocketChannel? _channel;

  Future<Stream<Object?>> connect() async {
    final channel = WebSocketChannel.connect(_endpoint);
    await channel.ready;
    _channel = channel;
    return channel.stream;
  }

  void sendMessage(String message) {
    _channel?.sink.add(message);
  }

  Future<void> disconnect() async {
    final channel = _channel;
    _channel = null;
    await channel?.sink.close();
  }
}
