import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';
import 'cart_quantity_selector_widget.dart';

class CartItemTileWidget extends StatelessWidget {
  final CartItem item;

  const CartItemTileWidget({
    required this.item,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0), // Cinza bem claro solicitado
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Linha principal: Imagem e Informações
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagem do produto em um quadrado pequeno
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  item.produto.imagePath,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              // Column com Nome, Descrição e Preço
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.produto.nome,
                      style: TextStyle(
                        fontFamily: GoogleFonts.orbitron().fontFamily,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.produto.descricao, // Descrição dinâmica do modelo
                      style: TextStyle(
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'R\$ ${item.produto.preco.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Divider(),
          const SizedBox(height: 10),
          // Área de Quantidade
          CartQuantitySelectorWidget(item: item),
          const SizedBox(height: 15),
          // Botão Excluir centralizado
          Center(
            child: InkWell(
              onTap: () => CartService().removerProdutoTotalmente(item.produto),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      'Excluir',
                      style: TextStyle(
                        color: Colors.red,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
