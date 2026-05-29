class UserModel {
  const UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.password,
  });

  final int id;
  final String email;
  final String username;
  final String password;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: _asInt(json['id']),
      email: (json['email'] ?? '').toString(),
      username: (json['username'] ?? '').toString(),
      password: (json['password'] ?? '').toString(),
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
