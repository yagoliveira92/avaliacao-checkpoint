import 'package:usedev_uninassau/src/models/product_model.dart';

class CartItemModel {
  const CartItemModel({
    required this.product,
    required this.quantity,
  });

  final ProductModel product;
  final int quantity;

  double get subtotal => product.price * quantity;

  String get formattedSubtotal {
    final value = subtotal.toStringAsFixed(2).replaceAll('.', ',');
    return 'R\$ $value';
  }

  CartItemModel copyWith({int? quantity}) {
    return CartItemModel(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }
}
