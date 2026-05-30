import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';

class CartQuantitySelectorWidget extends StatelessWidget {
  final CartItem item;

  const CartQuantitySelectorWidget({
    required this.item,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Quantidade: ',
          style: TextStyle(
            fontFamily: GoogleFonts.poppins().fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 8),
        Row(
          children: [
            // Botão [ - ]
            _CircularOutlineButton(
              icon: Icons.remove,
              onPressed: () => CartService().decrementQuantity(item.produto.id),
            ),
            const SizedBox(width: 8),
            // Número da quantidade [ N ]
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                item.quantidade.toString(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 8),
            // Botão [ + ]
            _CircularOutlineButton(
              icon: Icons.add,
              onPressed: () => CartService().incrementQuantity(item.produto.id),
            ),
          ],
        ),
      ],
    );
  }
}

class _CircularOutlineButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _CircularOutlineButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Icon(icon, size: 16, color: Colors.black),
      ),
    );
  }
}
