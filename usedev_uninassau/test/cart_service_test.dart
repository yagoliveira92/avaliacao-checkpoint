import 'package:flutter_test/flutter_test.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';
import 'package:usedev_uninassau/src/services/cart_service.dart';

void main() {
  late CartService cartService;

  const product = ProductModel(
    id: 1,
    nome: 'Produto teste',
    url: 'https://example.com/produto.png',
    preco: 10,
    descricao: 'Descricao do produto teste',
  );

  setUp(() {
    cartService = CartService();
    cartService.clear();
  });

  test('adiciona produto ao carrinho', () {
    cartService.addProduct(product);

    expect(cartService.items, hasLength(1));
    expect(cartService.totalItems, 1);
    expect(cartService.totalPrice, 10);
  });

  test('incrementa e decrementa quantidade', () {
    cartService.addProduct(product);
    cartService.incrementQuantity(product);
    cartService.decrementQuantity(product);

    expect(cartService.itemByProductId(product.id)?.quantity, 1);
    expect(cartService.totalItems, 1);
    expect(cartService.totalPrice, 10);
  });

  test('decrementa removendo item quando quantidade chega a zero', () {
    cartService.addProduct(product);
    cartService.decrementQuantity(product);

    expect(cartService.items, isEmpty);
    expect(cartService.totalItems, 0);
    expect(cartService.totalPrice, 0);
  });

  test('remove produto inteiro do carrinho', () {
    cartService.addProduct(product);
    cartService.incrementQuantity(product);
    cartService.removeProduct(product);

    expect(cartService.items, isEmpty);
    expect(cartService.totalItems, 0);
    expect(cartService.totalPrice, 0);
  });
}
