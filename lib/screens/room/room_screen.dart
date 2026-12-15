import 'package:flutter/material.dart';
import 'package:realtime_chat/models/room/room.dart';

class RoomScreen extends StatelessWidget {
  final Room room;

  const RoomScreen({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(room.name)),
      body: Center(child: Text('방 ID: ${room.id}')),
    );
  }
}
