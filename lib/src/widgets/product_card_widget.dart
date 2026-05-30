// lib/src/widgets/product_card_widget.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/produto_model.dart';
import '../services/cart_service.dart';

class ProductCardWidget extends StatelessWidget {
  final Produto produto;

  const ProductCardWidget({super.key, required this.produto});

  @override
  Widget build(BuildContext context) {
    final cartService = CartService();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      color: const Color(0xFF1A0033),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              produto.imagem,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 200,
                color: const Color(0xFF2D0066),
                child: const Icon(Icons.image_not_supported,
                    color: Colors.white24, size: 50),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 12, 15, 4),
            child: Text(
              produto.nome,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: GoogleFonts.orbitron().fontFamily,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
            child: Row(
              children: [
                if (produto.desconto > 0) ...[
                  Text(
                    'R\$ ${produto.preco.toStringAsFixed(2).replaceAll('.', ',')}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white38,
                      decoration: TextDecoration.lineThrough,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  produto.precoFormatado,
                  style: TextStyle(
                    fontSize: 22,
                    color: const Color(0xFF8FFF24),
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 8, 15, 15),
            child: ListenableBuilder(
              listenable: cartService,
              builder: (context, _) {
                final noCarrinho = cartService.contem(produto.id);
                return ElevatedButton.icon(
                  onPressed: () {
                    cartService.adicionarProduto(produto);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${produto.nome} adicionado ao carrinho!',
                          style: TextStyle(
                              fontFamily: GoogleFonts.poppins().fontFamily),
                        ),
                        backgroundColor: const Color(0xFF780BF7),
                        duration: const Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    );
                  },
                  icon: Icon(
                    noCarrinho
                        ? Icons.shopping_cart
                        : Icons.add_shopping_cart_outlined,
                    size: 18,
                  ),
                  label: Text(
                    noCarrinho ? 'Adicionar mais' : 'Adicionar ao carrinho',
                    style: TextStyle(
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF780BF7),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
