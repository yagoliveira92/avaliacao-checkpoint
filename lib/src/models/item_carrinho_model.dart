// lib/src/models/item_carrinho_model.dart

import 'produto_model.dart';

class ItemCarrinho {
  final Produto produto;
  int quantidade;

  ItemCarrinho({
    required this.produto,
    this.quantidade = 1,
  });

  double get subtotal => produto.precoComDesconto * quantidade;
}
