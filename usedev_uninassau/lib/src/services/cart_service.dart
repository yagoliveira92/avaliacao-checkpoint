import 'package:flutter/foundation.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final ProductModel product;
  final int quantity;

  double get total => product.preco * quantity;
}

class CartService extends ChangeNotifier {
  CartService._();

  static final CartService instance = CartService._();

  factory CartService() => instance;

  final Map<int, CartItem> _items = {};

  List<CartItem> get items => List.unmodifiable(_items.values);

  CartItem? itemByProductId(int productId) => _items[productId];

  int get totalItems {
    return _items.values.fold(0, (total, item) => total + item.quantity);
  }

  double get totalPrice {
    return _items.values.fold(0, (total, item) => total + item.total);
  }

  bool get isEmpty => _items.isEmpty;

  void addProduct(ProductModel product) {
    incrementQuantity(product);
  }

  void incrementQuantity(ProductModel product) {
    final currentItem = _items[product.id];

    _items[product.id] = CartItem(
      product: product,
      quantity: (currentItem?.quantity ?? 0) + 1,
    );

    notifyListeners();
  }

  void removeProduct(ProductModel product) {
    if (!_items.containsKey(product.id)) return;

    _items.remove(product.id);
    notifyListeners();
  }

  void decrementQuantity(ProductModel product) {
    final currentItem = _items[product.id];
    if (currentItem == null) return;

    if (currentItem.quantity <= 1) {
      _items.remove(product.id);
    } else {
      _items[product.id] = CartItem(
        product: product,
        quantity: currentItem.quantity - 1,
      );
    }

    notifyListeners();
  }

  void clear() {
    if (_items.isEmpty) return;

    _items.clear();
    notifyListeners();
  }
}
