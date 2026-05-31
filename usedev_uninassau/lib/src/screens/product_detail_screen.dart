import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';
import 'package:usedev_uninassau/src/screens/cart_screen.dart';
import 'package:usedev_uninassau/src/widgets/auth_scope.dart';
import 'package:usedev_uninassau/src/widgets/cart_icon_button.dart';
import 'package:usedev_uninassau/src/widgets/cart_scope.dart';
import 'package:usedev_uninassau/src/widgets/profile_icon_button.dart';
import 'package:usedev_uninassau/src/widgets/translated_description_text.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({required this.product, super.key});

  final ProductModel product;

  void _addToCart(BuildContext context) {
    CartScope.of(context).addToCart(product);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.title} adicionado ao carrinho'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _buyNow(BuildContext context) async {
    final loggedIn = await AuthScope.requireLogin(context);
    if (!loggedIn || !context.mounted) return;

    CartScope.of(context).addToCart(product);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CartScreen(highlightProductId: product.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 40),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Image.asset('assets/logo_usedev.png', height: 40),
        centerTitle: true,
        actions: const [
          ProfileIconButton(),
          SizedBox(width: 10),
          CartIconButton(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(
              product.image,
              height: 300,
              width: double.infinity,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  height: 300,
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
              errorBuilder: (_, __, ___) => const SizedBox(
                height: 300,
                child: Center(child: Icon(Icons.broken_image, size: 64)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  Text(
                    product.category.toUpperCase(),
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF780BF7),
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  Text(
                    product.title,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.orbitron().fontFamily,
                    ),
                  ),
                  Text(
                    product.formattedPrice,
                    style: TextStyle(
                      fontSize: 31,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  TranslatedDescriptionText(
                    description: product.description,
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _addToCart(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF780BF7),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text(
                      'Adicionar ao carrinho',
                      style: TextStyle(
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _buyNow(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8FFF24),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text(
                      'Comprar agora',
                      style: TextStyle(
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
