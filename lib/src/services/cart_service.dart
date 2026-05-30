import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usedev_uninassau/src/models/cart_item_model.dart';

class CartService extends ChangeNotifier {
  CartService._();
  static final CartService _instance = CartService._();
  factory CartService() => _instance;

  String? _userId;
  final List<CartItem> _items = [];

  String get _storageKey => 'carrinho_${_userId ?? 'anon'}';

  List<CartItem> get items => List.unmodifiable(_items);

  Future<void> loadCart(String userId) async {
    _userId = userId;
    _items.clear();
    try {
      final prefs = await SharedPreferences.getInstance();
      final json = prefs.getString(_storageKey);
      if (json != null) {
        final List<dynamic> data = jsonDecode(json) as List;
        _items.addAll(
          data.map((e) => _fromJson(e as Map<String, dynamic>)),
        );
      }
    } catch (e) {
      debugPrint('CartService.loadCart error: $e');
    }
    notifyListeners();
  }

  Future<void> saveCart() async {
    if (_userId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode(_items.map(_toJson).toList()),
      );
    } catch (e) {
      debugPrint('CartService.saveCart error: $e');
    }
  }

  void clearSession() {
    _items.clear();
    _userId = null;
    notifyListeners();
  }

  void addItem(CartItem item) {
    _items.add(item);
    notifyListeners();
    saveCart();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
    saveCart();
  }

  void incrementQuantidade(int index) {
    _items[index].quantidade++;
    notifyListeners();
    saveCart();
  }

  void decrementQuantidade(int index) {
    if (_items[index].quantidade > 1) {
      _items[index].quantidade--;
      notifyListeners();
      saveCart();
    }
  }

  void updateTamanho(int index, String tamanho) {
    _items[index].tamanho = tamanho;
    notifyListeners();
    saveCart();
  }

  int get totalItens => _items.fold(0, (sum, item) => sum + item.quantidade);

  double get totalValor =>
      _items.fold(0.0, (sum, item) => sum + item.preco * item.quantidade);

  double get frete => _items.isEmpty ? 0.0 : 8.0;

  double get total => totalValor + frete;

  static CartItem _fromJson(Map<String, dynamic> j) => CartItem(
        nome: j['nome'] as String,
        imagemUrl: j['imagemUrl'] as String,
        preco: (j['preco'] as num).toDouble(),
        quantidade: j['quantidade'] as int,
        tamanho: j['tamanho'] as String? ?? '',
      );

  static Map<String, dynamic> _toJson(CartItem item) => {
        'nome': item.nome,
        'imagemUrl': item.imagemUrl,
        'preco': item.preco,
        'quantidade': item.quantidade,
        'tamanho': item.tamanho,
      };
}
