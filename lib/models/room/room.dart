class Room {
  final int id;
  final String name;

  const Room({required this.id, required this.name});

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(id: json['id'] as int, name: json['name'] as String);
  }
}
