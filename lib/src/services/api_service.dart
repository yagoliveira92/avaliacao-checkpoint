import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:usedev_uninassau/src/models/produto_model.dart';

class ApiService {
  static const String _baseUrl = 'https://usedev-api.example.com';

  Future<List<Produto>> getProdutos() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/produtos'))
          .timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body) as List;
        return data
            .map((e) => Produto.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      throw Exception('Status ${response.statusCode}');
    } catch (_) {
      return _produtosMock;
    }
  }

  Future<String?> login(String email, String senha) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email': email, 'senha': senha}),
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return data['token'] as String?;
      }
      return null;
    } catch (_) {
      if (email.isNotEmpty && senha.isNotEmpty) {
        return 'mock_jwt_${DateTime.now().millisecondsSinceEpoch}';
      }
      return null;
    }
  }

  static final List<Produto> _produtosMock = [
    const Produto(
      nome: 'Camiseta Capy',
      imagemUrl: 'assets/products/produto_00.png',
      preco: 28.0,
      descricao: 'Camiseta 100% algodão com estampa exclusiva da Capy.',
      mostrarTamanho: true,
    ),
    const Produto(
      nome: 'Mousepad Café',
      imagemUrl: 'assets/products/produto_01.png',
      preco: 18.0,
      descricao:
          'Mousepad extra grande antiderrapante com estampa temática café.',
    ),
    const Produto(
      nome: 'Caneca Bug',
      imagemUrl: 'assets/products/produto_02.png',
      preco: 28.0,
      descricao: 'Caneca de cerâmica 350ml com design exclusivo Bug.',
    ),
    const Produto(
      nome: 'Boné 404',
      imagemUrl: 'assets/products/produto_03.png',
      preco: 25.0,
      descricao: 'Boné aba curva com bordado exclusivo 404.',
    ),
    const Produto(
      nome: 'Quadro While',
      imagemUrl: 'assets/products/produto_04.png',
      preco: 22.0,
      descricao: 'Quadro decorativo para deixar seu setup mais estiloso.',
    ),
  ];
}
