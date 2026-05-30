import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  // Singleton Pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final _storage = const FlutterSecureStorage();
  static const String _baseUrl = 'https://api.exemplo.com/v1';
  static const String _tokenKey = 'jwt_token';

  /// Realiza login e armazena o token JWT com segurança.
  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        body: json.encode({'email': email, 'password': password}),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final String token = data['token'];
        await _storage.write(key: _tokenKey, value: token);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Recupera o token salvo.
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Verifica se o usuário possui um token (simulando estar logado).
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Remove o token (logout).
  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
  }
}
