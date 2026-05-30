import 'package:flutter/foundation.dart';
import 'package:usedev_uninassau/src/models/produto_model.dart';
import '../models/cart_item.dart';

class CartService extends ChangeNotifier {
  // Padrão Singleton
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _items = [];

  // Getter para os itens do carrinho (imutável para proteção)
  List<CartItem> get items => List.unmodifiable(_items);

  /// Adiciona um produto ao carrinho. 
  /// Se já existir, incrementa a quantidade.
  void addItem(Produto produto) {
    try {
      final index = _items.indexWhere((item) => item.produto.id == produto.id);
      if (index != -1) {
        _items[index].quantidade++;
      } else {
        _items.add(CartItem(produto: produto));
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Erro ao adicionar item ao carrinho: $e');
    }
  }

  /// Remove um item do carrinho pelo ID do produto.
  void removeItem(String produtoId) {
    _items.removeWhere((item) => item.produto.id == produtoId);
    notifyListeners();
  }

  /// Remove o produto totalmente do carrinho, independente da quantidade.
  void removerProdutoTotalmente(Produto produto) {
    _items.removeWhere((item) => item.produto.id == produto.id);
    notifyListeners();
  }

  /// Incrementa a quantidade de um item específico.
  void incrementQuantity(String produtoId) {
    final index = _items.indexWhere((item) => item.produto.id == produtoId);
    if (index != -1) {
      _items[index].quantidade++;
      notifyListeners();
    }
  }

  /// Decrementa a quantidade de um item específico.
  /// Se a quantidade chegar a 1, a próxima chamada remove o item.
  void decrementQuantity(String produtoId) {
    final index = _items.indexWhere((item) => item.produto.id == produtoId);
    if (index != -1) {
      if (_items[index].quantidade > 1) {
        _items[index].quantidade--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  /// Calcula o valor total do carrinho (preco * quantidade).
  double get valorTotal {
    return _items.fold(
      0.0,
      (total, item) => total + (item.produto.preco * item.quantidade),
    );
  }

  /// Getter para compatibilidade se necessário, aponta para valorTotal.
  double get totalValue => valorTotal;

  /// Limpa o carrinho.
  void clear() {
    _items.clear();
    notifyListeners();
  }
}
