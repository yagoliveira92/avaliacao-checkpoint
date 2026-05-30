// lib/src/services/auth_service.dart

import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthService {
  static const String _baseUrl = 'https://dummyjson.com';
  static const String _tokenKey = 'auth_token';
  static const String _usernameKey = 'auth_username';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Singleton
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  Future<bool> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
          'expiresInMins': 60,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final token = data['token'] as String?;
        final user = data['username'] as String?;

        if (token != null && token.isNotEmpty) {
          await _storage.write(key: _tokenKey, value: token);
          await _storage.write(key: _usernameKey, value: user ?? username);
          return true;
        }
      }
      return false;
    } catch (e) {
      throw Exception('Falha na conexão. Verifique sua internet.');
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _usernameKey);
  }

  Future<bool> estaLogado() async {
    final token = await _storage.read(key: _tokenKey);
    return token != null && token.isNotEmpty;
  }

  Future<String?> getUsername() async {
    return _storage.read(key: _usernameKey);
  }

  Future<String?> getToken() async {
    return _storage.read(key: _tokenKey);
  }
}
