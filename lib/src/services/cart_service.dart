// lib/src/services/cart_service.dart

import 'package:flutter/foundation.dart';
import '../models/item_carrinho_model.dart';
import '../models/produto_model.dart';

class CartService extends ChangeNotifier {
  // Singleton
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<ItemCarrinho> _itens = [];

  List<ItemCarrinho> get itens => List.unmodifiable(_itens);

  int get quantidadeTotal =>
      _itens.fold(0, (soma, item) => soma + item.quantidade);

  double get valorTotal =>
      _itens.fold(0.0, (soma, item) => soma + item.subtotal);

  bool contem(int produtoId) =>
      _itens.any((item) => item.produto.id == produtoId);

  void adicionarProduto(Produto produto) {
    final index = _itens.indexWhere((item) => item.produto.id == produto.id);
    if (index >= 0) {
      _itens[index].quantidade++;
    } else {
      _itens.add(ItemCarrinho(produto: produto));
    }
    notifyListeners();
  }

  void removerProduto(int produtoId) {
    _itens.removeWhere((item) => item.produto.id == produtoId);
    notifyListeners();
  }

  void incrementar(int produtoId) {
    final index = _itens.indexWhere((item) => item.produto.id == produtoId);
    if (index >= 0) {
      _itens[index].quantidade++;
      notifyListeners();
    }
  }

  void decrementar(int produtoId) {
    final index = _itens.indexWhere((item) => item.produto.id == produtoId);
    if (index >= 0) {
      if (_itens[index].quantidade > 1) {
        _itens[index].quantidade--;
      } else {
        _itens.removeAt(index);
      }
      notifyListeners();
    }
  }

  void limpar() {
    _itens.clear();
    notifyListeners();
  }
}
