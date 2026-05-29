import 'package:usedev_uninassau/src/models/user_model.dart';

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

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      id: _asInt(json['id']),
      username: (json['username'] ?? json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      accessToken: (json['accessToken'] ?? json['token'] ?? '').toString(),
    );
  }

  factory LoginResponseModel.fromUser(UserModel user) {
    return LoginResponseModel(
      id: user.id,
      username: user.username,
      email: user.email,
      accessToken:
          'fake-store-token-${user.id}-${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
