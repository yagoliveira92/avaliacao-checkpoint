import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/cart_service.dart';
import '../screens/cart_screen.dart';

class CustomAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final bool isCartScreen;

  const CustomAppBarWidget({
    super.key,
    this.isCartScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const Icon(Icons.menu, size: 40),
      title: Image.asset('assets/logo_usedev.png', height: 40),
      centerTitle: true,
      actions: [
        const Icon(Icons.person_outline, size: 40),
        const SizedBox(width: 10),
        ListenableBuilder(
          listenable: CartService(),
          builder: (context, child) {
            final cartCount = CartService().items.length;
            return Badge(
              label: Text(cartCount.toString()),
              isLabelVisible: cartCount > 0,
              child: IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, size: 30),
                onPressed: () {
                  if (!isCartScreen) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const CartScreen()),
                    );
                  }
                },
              ),
            );
          },
        ),
        const SizedBox(width: 25),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'O que você procura?',
              hintStyle: TextStyle(
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: Colors.grey,
              ),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(120);
}
