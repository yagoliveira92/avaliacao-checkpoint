import 'package:flutter/material.dart';

class ProductDetailsImageWidget extends StatelessWidget {
  final String imagePath;

  const ProductDetailsImageWidget({
    required this.imagePath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Image.asset(
          imagePath,
          height: 300,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
