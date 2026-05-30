// lib/src/services/produto_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produto_model.dart';

class ProdutoService {
  static const String _baseUrl = 'https://dummyjson.com';

  Future<List<Produto>> getProdutos({int limit = 10}) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/products?limit=$limit'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final lista = (data['products'] as List<dynamic>?) ?? [];
        return lista
            .map((p) => Produto.fromJson(p as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Erro ao carregar produtos.');
      }
    } catch (e) {
      throw Exception('Falha na conexão. Verifique sua internet.');
    }
  }
}
