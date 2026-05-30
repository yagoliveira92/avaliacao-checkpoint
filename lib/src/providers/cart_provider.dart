import 'package:flutter/material.dart';

class CartItem {
  CartItem({
    required this.nome,
    required this.imagemUrl,
    required this.preco,
    required this.quantidade,
    this.tamanho = '',
  });

  final String nome;
  final String imagemUrl;
  final double preco;
  int quantidade;
  String tamanho;
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  void addItem(CartItem item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void updateQuantidade(int index, int quantidade) {
    _items[index].quantidade = quantidade;
    notifyListeners();
  }

  void updateTamanho(int index, String tamanho) {
    _items[index].tamanho = tamanho;
    notifyListeners();
  }

  int get totalItens => _items.fold(0, (sum, item) => sum + item.quantidade);

  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.preco * item.quantidade);

  double get frete => _items.isEmpty ? 0.0 : 8.0;

  double get total => subtotal + frete;
}
