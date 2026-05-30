import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/models/produto_model.dart';
import 'package:usedev_uninassau/src/screens/product_details_screen.dart';
import '../services/cart_service.dart';

class ProductCardWidget extends StatelessWidget {
  const ProductCardWidget({
    required this.produto,
    super.key,
  });

  final Produto produto;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      // Design mais quadrado conforme Figma
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      elevation: 2,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailsScreen(produto: produto),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Imagem centralizada
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Image.asset(
                produto.imagePath,
                height: 180,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 180,
                  color: Colors.grey[50],
                  child: const Icon(Icons.image_not_supported, size: 40),
                ),
              ),
            ),
            // Nome com fonte menor conforme Figma
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 5),
              child: Text(
                produto.nome,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: GoogleFonts.orbitron().fontFamily,
                ),
              ),
            ),
            // Preço formatado como moeda logo abaixo
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Text(
                produto.preco.toStringAsFixed(2),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                ),
              ),
            ),
            // Botão comprar
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
              child: ElevatedButton(
                onPressed: () {
                  CartService().addItem(produto);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${produto.nome} adicionado ao carrinho!'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                child: Text(
                  'COMPRAR',
                  style: TextStyle(
                    fontFamily: GoogleFonts.orbitron().fontFamily,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
