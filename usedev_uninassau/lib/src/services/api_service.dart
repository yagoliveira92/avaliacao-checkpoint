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
  }

  Future<LoginResponseModel> login({
    required String username,
    required String password,
  }) async {
    final response = await _client.post(
      _uri('/auth/login'),
      headers: _postJsonHeaders,
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Login invalido: ${response.statusCode}');
    }

    return LoginResponseModel.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
      username: username,
    );
  }

  Uri _uri(String path) => _baseUrl.replace(path: path);
}
