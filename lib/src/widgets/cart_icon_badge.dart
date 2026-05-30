import 'package:flutter/material.dart';
import 'package:usedev_uninassau/src/services/cart_service.dart';

class CartIconBadge extends StatelessWidget {
  const CartIconBadge({this.onTap, super.key});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartService(),
      builder: (context, _) {
        final total = CartService().totalItens;
        return GestureDetector(
          onTap: onTap,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.shopping_cart_outlined, size: 40),
              if (total > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: const Color(0xFF7B2FBE),
                    child: Text(
                      '$total',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
