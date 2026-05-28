import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:usedev_uninassau/src/models/auth_response_model.dart';
import 'package:usedev_uninassau/src/services/secure_storage_service.dart';

class LoginService {
  static final LoginService _instance = LoginService._internal();

  factory LoginService() => _instance;

  LoginService._internal();

  static const _loginUrl = 'https://fakestoreapi.com/auth/login';

  final SecureStorageService _secureStorage = SecureStorageService();

  Future<AuthResponseModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(_loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final auth = AuthResponseModel.fromJson(data);
        await _secureStorage.saveToken(auth.token);
        return auth;
      }

      if (response.statusCode == 400) {
        throw Exception('Usuário ou senha inválidos.');
      }

      throw Exception('Falha no login. Tente novamente mais tarde.');
    } on Exception {
      rethrow;
    } catch (_) {
      throw Exception('Falha na conexão. Verifique sua internet.');
    }
  }

  Future<String?> getToken() => _secureStorage.getToken();

  Future<bool> isLoggedIn() => _secureStorage.hasToken();

  Future<void> logout() => _secureStorage.deleteToken();
}
