class UserModel {
  const UserModel({
    required this.email,
    required this.name,
  });

  final String email;
  final String name;

  String get displayName {
    final trimmed = name.trim();
    if (trimmed.isNotEmpty) return trimmed;

    final localPart = email.split('@').first;
    if (localPart.isEmpty) return 'Usuário';
    return localPart[0].toUpperCase() + localPart.substring(1);
  }
}
