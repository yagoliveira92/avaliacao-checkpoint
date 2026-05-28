import 'package:flutter/material.dart';
import 'package:usedev_uninassau/src/screens/cart_screen.dart';
import 'package:usedev_uninassau/src/screens/login_screen.dart';
import 'package:usedev_uninassau/src/services/cart_service.dart';
import 'package:usedev_uninassau/src/services/login_service.dart';

class CustomAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBarWidget({
    super.key,
    this.title,
    this.showLoginAction = true,
    this.showLogoutAction = true,
    this.showCartAction = true,
    this.showLeading = true,
    this.automaticallyImplyLeading = false,
    this.additionalActions = const [],
  });

  final Widget? title;
  final bool showCartAction;
  final bool showLoginAction;
  final bool showLogoutAction;
  final bool showLeading;
  final bool automaticallyImplyLeading;
  final List<Widget> additionalActions;

  static const _purple = Color(0xFF780BF7);
  static const _iconSize = 40.0;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final cartService = CartService();
    final canPop = Navigator.of(context).canPop();

    return AppBar(
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: showLeading
          ? canPop
              ? IconButton(
                  icon: const Icon(Icons.arrow_back, size: _iconSize),
                  tooltip: 'Voltar',
                  onPressed: () => Navigator.of(context).pop(),
                )
              : const IconButton(
                  icon: Icon(Icons.menu, size: _iconSize),
                  tooltip: 'Menu',
                  onPressed: null,
                )
          : null,
      title: title ?? Image.asset('assets/logo_usedev.png', height: 40),
      centerTitle: true,
      actions: [
        ...additionalActions,
        if (showLoginAction)
          IconButton(
            icon: const Icon(Icons.person_outline, size: _iconSize),
            tooltip: 'Login',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => const LoginScreen(),
                ),
              );
            },
          ),
        if (showLogoutAction)
          FutureBuilder<bool>(
            future: LoginService().isLoggedIn(),
            builder: (context, snapshot) {
              final isLoggedIn = snapshot.data ?? false;
              if (!isLoggedIn) {
                return const SizedBox.shrink();
              }

              return IconButton(
                icon: const Icon(Icons.logout, size: 34),
                tooltip: 'Sair',
                onPressed: () async {
                  await LoginService().logout();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Você saiu da sua conta.')),
                  );
                },
              );
            },
          ),
        if (showCartAction)
          ListenableBuilder(
            listenable: cartService,
            builder: (context, _) {
              final count = cartService.itemCount;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      size: _iconSize,
                    ),
                    tooltip: 'Carrinho',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => const CartScreen(),
                        ),
                      );
                    },
                  ),
                  if (count > 0)
                    Positioned(
                      right: 4,
                      top: 4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: _purple,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Text(
                          '$count',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        const SizedBox(width: 16),
      ],
    );
  }
}
