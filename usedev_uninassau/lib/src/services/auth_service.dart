import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:usedev_uninassau/src/models/user_model.dart';

class _StoredUser {
  const _StoredUser({required this.password, required this.name});

  final String password;
  final String name;
}

class AuthService {
  static const _loggedUserKey = 'logged_user_email';
  static const _usersKey = 'registered_users';

  String _defaultNameFromEmail(String email) {
    final localPart = email.split('@').first;
    if (localPart.isEmpty) return 'Usuário';
    return localPart[0].toUpperCase() + localPart.substring(1);
  }

  Future<Map<String, _StoredUser>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null) return {};

    final decoded = json.decode(raw) as Map<String, dynamic>;
    return decoded.map((email, value) {
      if (value is String) {
        return MapEntry(
          email,
          _StoredUser(
            password: value,
            name: _defaultNameFromEmail(email),
          ),
        );
      }

      final map = value as Map<String, dynamic>;
      final name = (map['name'] as String?)?.trim() ?? '';
      return MapEntry(
        email,
        _StoredUser(
          password: map['password'] as String,
          name: name.isNotEmpty ? name : _defaultNameFromEmail(email),
        ),
      );
    });
  }

  Future<void> _saveUsers(Map<String, _StoredUser> users) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = users.map(
      (email, user) => MapEntry(email, {
        'password': user.password,
        'name': user.name,
      }),
    );
    await prefs.setString(_usersKey, json.encode(encoded));
  }

  Future<UserModel> _userFromEmail(String email) async {
    final users = await _getUsers();
    final stored = users[email];
    if (stored == null) {
      return UserModel(email: email, name: _defaultNameFromEmail(email));
    }
    return UserModel(email: email, name: stored.name);
  }

  Future<UserModel?> getLoggedInUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_loggedUserKey);
    if (email == null || email.isEmpty) return null;
    return _userFromEmail(email);
  }

  Future<UserModel> register(
    String name,
    String email,
    String password,
  ) async {
    final normalizedEmail = email.trim().toLowerCase();
    final trimmedName = name.trim();
    final users = await _getUsers();

    if (users.containsKey(normalizedEmail)) {
      throw AuthException('Este email já está cadastrado.');
    }

    users[normalizedEmail] = _StoredUser(
      password: password,
      name: trimmedName,
    );
    await _saveUsers(users);
    return _persistLogin(normalizedEmail);
  }

  Future<UserModel> login(String email, String password) async {
    final normalizedEmail = email.trim().toLowerCase();
    final users = await _getUsers();

    if (users[normalizedEmail]?.password != password) {
      throw AuthException('Email ou senha inválidos.');
    }

    return _persistLogin(normalizedEmail);
  }

  Future<UserModel> _persistLogin(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_loggedUserKey, email);
    return _userFromEmail(email);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loggedUserKey);
  }
}

class AuthException implements Exception {
  AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}
