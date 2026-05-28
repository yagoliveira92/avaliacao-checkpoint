import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:usedev_uninassau/src/models/product_model.dart';

class ProductService {
  static final ProductService _instance = ProductService._internal();
  factory ProductService() => _instance;
  ProductService._internal();

  final String _baseUrl = 'https://fakestoreapi.com/products';

  Future<List<ProductModel>> getAllProducts() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body) as List<dynamic>;
        return data
            .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      throw Exception('Não foi possível carregar os produtos.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Falha na conexão. Verifique sua internet.');
    }
  }

  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/$id'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        return ProductModel.fromJson(data);
      }

      throw Exception('Produto não encontrado.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Falha na conexão. Verifique sua internet.');
    }
  }
}
