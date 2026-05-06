import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/widgets/hero_section_widget.dart';
import 'package:usedev_uninassau/src/widgets/product_card_widget.dart';
import 'package:usedev_uninassau/src/widgets/subscription_section_widget.dart';
import 'package:usedev_uninassau/src/service/product_service.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';

class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  _InitialScreenState createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {

  final ProductService _productService = ProductService();
  late Future<List<ProductModel>> _productsFuture;
  
  @override
  void initState() {
    super.initState();
    _productsFuture = _productService.getAllProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu, size: 40),
        title: Image.asset('assets/logo_usedev.png', height: 40),
        centerTitle: true,
        actions: [
          Icon(Icons.person_outline, size: 40),
          SizedBox(width: 10),
          Icon(Icons.shopping_cart_outlined, size: 40),
          SizedBox(width: 25),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 20,
          crossAxisAlignment: .stretch,
          children: [
            HeroSectionWidget(),
            Text(
              'Promos Especiais',
              textAlign: .center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: .bold,
                fontFamily: GoogleFonts.orbitron().fontFamily,
              ),
            ),
            FutureBuilder<List<ProductModel>>(
              future: _productsFuture,
              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {

                  return Center(child: CircularProgressIndicator());

                } else if (snapshot.hasError) {

                  return Center(
                    child: Text(
                      'Erro ao carregar produtos' , 
                      style: TextStyle(color: Colors.red),
                    ),
                  );

                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {

                  return Center(child: Text('Nenhum produto encontrado'));

                } else {

                  final List<ProductModel> products = snapshot.data!;

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCardWidget(
                        nome: product.title,
                        url: product.image,
                        preco: 'R\$ ${product.price.toStringAsFixed(2)}',
                      );
                    },
                  );
                }
              },
            ),
            SubscriptionSectionWidget(),
          ],
        ),
      ),
    );
  }
}
