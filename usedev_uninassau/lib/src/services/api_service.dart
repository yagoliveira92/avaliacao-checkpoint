import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:usedev_uninassau/src/models/login_response_model.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';

class ApiService {
  ApiService({http.Client? client, String? baseUrl})
    : _client = client ?? http.Client(),
      _baseUrl = Uri.parse(baseUrl ?? 'https://fakestoreapi.com');

  final http.Client _client;
  final Uri _baseUrl;
  static const _jsonHeaders = {'Accept': 'application/json'};
  static const _postJsonHeaders = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  Future<List<ProductModel>> getProdutos() async {
    try {
      final response = await _client.get(
        _uri('/products'),
        headers: _jsonHeaders,
      );

      if (response.statusCode != 200) {
        throw Exception('Erro ao buscar produtos: ${response.statusCode}');
      }

      final products = jsonDecode(response.body) as List<dynamic>;

      return products
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (error) {
      throw Exception('Nao foi possivel carregar os produtos: $error');
    }
  }

  Future<LoginResponseModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _postWithRetry(
        '/auth/login',
        body: {'username': username, 'password': password},
      );

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('Login invalido: ${response.statusCode}');
      }

      return LoginResponseModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
        username: username,
      );
    } catch (error) {
      throw Exception('Nao foi possivel fazer login: $error');
    }
  }

  Future<http.Response> _postWithRetry(
    String path, {
    required Map<String, Object?> body,
  }) async {
    Object? lastError;

    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        final response = await _client.post(
          _uri(path),
          headers: _postJsonHeaders,
          body: jsonEncode(body),
        );

        if (response.statusCode < 500) {
          return response;
        }

        lastError = 'Erro no servidor: ${response.statusCode}';
      } catch (error) {
        lastError = error;
      }

      await Future<void>.delayed(const Duration(milliseconds: 300));
    }

    throw Exception(lastError ?? 'Erro desconhecido');
  }

  Uri _uri(String path) => _baseUrl.replace(path: path);
}
