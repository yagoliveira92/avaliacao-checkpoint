import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../widgets/custom_app_bar_widget.dart';
import '../widgets/custom_back_button_widget.dart';
import '../widgets/cart_item_tile_widget.dart';
import '../widgets/cart_footer_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarWidget(isCartScreen: true),
      body: ListenableBuilder(
        listenable: CartService(),
        builder: (context, child) {
          final items = CartService().items;

          if (items.isEmpty) {
            return const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomBackButtonWidget(label: 'Meu Carrinho'),
                Expanded(
                  child: Center(
                    child: Text('Seu carrinho está vazio.'),
                  ),
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomBackButtonWidget(label: 'Meu Carrinho'),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return CartItemTileWidget(item: items[index]);
                  },
                ),
              ),
              CartFooterWidget(total: CartService().valorTotal),
            ],
          );
        },
      ),
    );
  }
}
