class AuthSessionModel {
  const AuthSessionModel({
    required this.token,
    required this.username,
    required this.email,
    required this.expiresAt,
  });

  final String token;
  final String username;
  final String email;
  final DateTime expiresAt;
}
