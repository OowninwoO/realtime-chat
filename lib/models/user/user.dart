class User {
  final int id;
  final String provider;
  final String? email;
  final String? displayName;
  final String? profileImageUrl;

  const User({
    required this.id,
    required this.provider,
    this.email,
    this.displayName,
    this.profileImageUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      provider: json['provider'] as String,
      email: json['email'] as String?,
      displayName: json['displayName'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
    );
  }
}
