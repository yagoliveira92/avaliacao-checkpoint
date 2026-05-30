import 'package:flutter/material.dart';
import 'package:usedev_uninassau/src/models/produto_model.dart';
import '../widgets/custom_app_bar_widget.dart';
import '../widgets/custom_back_button_widget.dart';
import '../widgets/product_details_image_widget.dart';
import '../widgets/product_details_info_widget.dart';
import '../widgets/add_to_cart_button_widget.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Produto produto;

  const ProductDetailsScreen({
    required this.produto,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarWidget(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CustomBackButtonWidget(label: 'Detalhes do Produto'),
            ProductDetailsImageWidget(imagePath: produto.imagePath),
            ProductDetailsInfoWidget(
              nome: produto.nome,
              preco: produto.preco,
              descricao: produto.descricao,
            ),
            AddToCartButtonWidget(produto: produto),
          ],
        ),
      ),
    );
  }
}
