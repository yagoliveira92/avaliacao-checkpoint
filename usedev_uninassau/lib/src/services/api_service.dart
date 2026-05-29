import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:usedev_uninassau/src/models/login_response_model.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';
import 'package:usedev_uninassau/src/models/user_model.dart';

class ApiService {
  ApiService({http.Client? client, String? baseUrl})
    : _client = client ?? http.Client(),
      _baseUrl = Uri.parse(baseUrl ?? 'https://fakestoreapi.com');

  final http.Client _client;
  final Uri _baseUrl;
  static const _jsonHeaders = {'Accept': 'application/json'};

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
    final response = await _client.get(_uri('/users'), headers: _jsonHeaders);

    if (response.statusCode != 200) {
      throw Exception('Login invalido: ${response.statusCode}');
    }

    final users = (jsonDecode(response.body) as List<dynamic>)
        .map((item) => UserModel.fromJson(item as Map<String, dynamic>))
        .toList();

    final user = users.cast<UserModel?>().firstWhere(
      (item) => item?.username == username && item?.password == password,
      orElse: () => null,
    );

    if (user == null) {
      throw Exception('Usuario ou senha invalidos');
    }

    return LoginResponseModel.fromUser(user);
  }

  Uri _uri(String path) => _baseUrl.replace(path: path);
}
