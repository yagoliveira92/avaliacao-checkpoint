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
    late final http.Response response;

    try {
      response = await http.post(
        Uri.parse(_loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'username': username, 'password': password}),
      );
    } on Exception {
      throw Exception('Falha na conexão. Verifique sua internet.');
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      final auth = AuthResponseModel.fromJson(data);
      await _secureStorage.saveToken(auth.token);
      return auth;
    }

    if (response.statusCode == 400 || response.statusCode == 401) {
      throw Exception('Usuário ou senha inválidos.');
    }

    throw Exception('Falha no login. Tente novamente mais tarde.');
  }

  Future<String?> getToken() => _secureStorage.getToken();

  Future<bool> isLoggedIn() => _secureStorage.hasToken();

  Future<void> logout() => _secureStorage.deleteToken();
}
