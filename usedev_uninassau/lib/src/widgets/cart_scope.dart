import 'package:flutter/material.dart';
import 'package:usedev_uninassau/src/models/cart_item_model.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';

class CartScope extends InheritedWidget {
  const CartScope({
    required this.items,
    required this.totalItemCount,
    required this.totalPrice,
    required this.addToCart,
    required this.removeFromCart,
    required this.incrementQuantity,
    required this.decrementQuantity,
    required this.clearCart,
    required super.child,
    super.key,
  });

  final List<CartItemModel> items;
  final int totalItemCount;
  final double totalPrice;
  final void Function(ProductModel product) addToCart;
  final void Function(int productId) removeFromCart;
  final void Function(int productId) incrementQuantity;
  final void Function(int productId) decrementQuantity;
  final VoidCallback clearCart;

  String get formattedTotalPrice {
    final value = totalPrice.toStringAsFixed(2).replaceAll('.', ',');
    return 'R\$ $value';
  }

  static CartScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope não encontrado na árvore de widgets');
    return scope!;
  }

  @override
  bool updateShouldNotify(CartScope oldWidget) {
    return items != oldWidget.items ||
        totalItemCount != oldWidget.totalItemCount ||
        totalPrice != oldWidget.totalPrice;
  }
}
