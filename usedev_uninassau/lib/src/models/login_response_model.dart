class LoginResponseModel {
  const LoginResponseModel({
    required this.id,
    required this.username,
    required this.email,
    required this.accessToken,
  });

  final int id;
  final String username;
  final String email;
  final String accessToken;

  factory LoginResponseModel.fromJson(
    Map<String, dynamic> json, {
    String? username,
  }) {
    return LoginResponseModel(
      id: _asInt(json['id']),
      username: (json['username'] ?? json['name'] ?? username ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      accessToken: (json['accessToken'] ?? json['token'] ?? '').toString(),
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
