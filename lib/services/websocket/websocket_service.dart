import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  static final Uri _endpoint = Uri.parse('ws://192.168.35.4:8080/ws');

  WebSocketChannel? _channel;

  Future<Stream<Object?>> connect() async {
    final channel = WebSocketChannel.connect(_endpoint);
    _channel = channel;
    await channel.ready;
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
