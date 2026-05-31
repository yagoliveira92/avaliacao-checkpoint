import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/screens/initial_screen.dart';
import 'package:usedev_uninassau/src/widgets/auth_scope.dart';
import 'package:usedev_uninassau/src/widgets/cart_icon_button.dart';
import 'package:usedev_uninassau/src/widgets/cart_scope.dart';
import 'package:usedev_uninassau/src/widgets/profile_icon_button.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({this.highlightProductId, super.key});

  final int? highlightProductId;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int? _highlightedProductId;

  @override
  void initState() {
    super.initState();
    _highlightedProductId = widget.highlightProductId;
    if (_highlightedProductId != null) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() => _highlightedProductId = null);
        }
      });
    }
  }

  Future<void> _finalizePurchase(BuildContext context) async {
    final cart = CartScope.of(context);

    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Seu carrinho está vazio. Adicione produtos antes de finalizar.',
            style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily),
          ),
        ),
      );
      return;
    }

    final loggedIn = await AuthScope.requireLogin(context);
    if (!loggedIn || !context.mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          'Confirmar compra',
          style: TextStyle(fontFamily: GoogleFonts.orbitron().fontFamily),
        ),
        content: Text(
          'Deseja finalizar a compra no valor de ${cart.formattedTotalPrice}?',
          style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancelar',
              style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF780BF7),
            ),
            child: Text(
              'Confirmar',
              style: TextStyle(
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    cart.clearCart();

    if (!context.mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const InitialScreen()),
      (_) => false,
    );

    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Compra finalizada com sucesso!',
          style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);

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
      body: cart.items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'Seu carrinho está vazio.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                  ),
                ),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      final isHighlighted =
                          _highlightedProductId == item.product.id;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(0),
                          border: isHighlighted
                              ? Border.all(
                                  color: const Color(0xFF780BF7),
                                  width: 3,
                                )
                              : null,
                          boxShadow: isHighlighted
                              ? [
                                  BoxShadow(
                                    color: const Color(0xFF780BF7)
                                        .withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                  ),
                                ]
                              : null,
                        ),
                        child: Card(
                          margin: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                          elevation: 5,
                          color: isHighlighted
                              ? const Color(0xFF780BF7).withValues(alpha: 0.08)
                              : null,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  item.product.image,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, __, ___) => const SizedBox(
                                    width: 80,
                                    height: 80,
                                    child: Icon(Icons.broken_image),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Text(
                                        item.product.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          fontFamily:
                                              GoogleFonts.orbitron().fontFamily,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        item.formattedSubtotal,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontFamily:
                                              GoogleFonts.poppins().fontFamily,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          IconButton(
                                            onPressed: () =>
                                                cart.decrementQuantity(
                                              item.product.id,
                                            ),
                                            icon: const Icon(
                                              Icons.remove_circle_outline,
                                            ),
                                          ),
                                          Text(
                                            '${item.quantity}',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontFamily: GoogleFonts.poppins()
                                                  .fontFamily,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () =>
                                                cart.incrementQuantity(
                                              item.product.id,
                                            ),
                                            icon: const Icon(
                                              Icons.add_circle_outline,
                                            ),
                                          ),
                                          const Spacer(),
                                          IconButton(
                                            onPressed: () => cart.removeFromCart(
                                              item.product.id,
                                            ),
                                            icon: const Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  color: const Color(0xFF8FFF24),
                  child: Text(
                    'Total: ${cart.formattedTotalPrice}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.orbitron().fontFamily,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _finalizePurchase(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF780BF7),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: Text(
                        'Finalizar compra',
                        style: TextStyle(
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
