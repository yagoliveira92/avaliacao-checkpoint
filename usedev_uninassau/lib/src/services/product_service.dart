import 'package:usedev_uninassau/src/models/produto_model.dart';
import 'produto_repository.dart';

class ProductService {
  /// Busca a lista de produtos mockados com um delay simulado.
  Future<List<Produto>> getProducts() async {
    // Simula um delay de rede de 1 segundo
    return Future.delayed(
      const Duration(seconds: 1),
      () => ProdutoRepository.produtosMockados,
    );
  }
}
