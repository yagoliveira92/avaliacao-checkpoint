import 'package:flutter/material.dart';
import 'package:usedev_uninassau/src/widgets/cart_icon_badge.dart';

class CustomAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBarWidget({this.onCartTap, super.key});

  final VoidCallback? onCartTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Builder(
        builder: (ctx) => GestureDetector(
          onTap: () => Scaffold.of(ctx).openDrawer(),
          child: const Icon(Icons.menu, size: 40),
        ),
      ),
      title: Image.asset('assets/logo_usedev.png', height: 40),
      centerTitle: true,
      actions: [
        const Icon(Icons.person_outline, size: 40),
        const SizedBox(width: 10),
        CartIconBadge(onTap: onCartTap),
        const SizedBox(width: 25),
      ],
    );
  }
}
