import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/models/produto_model.dart';
import '../services/product_service.dart';
import '../widgets/custom_app_bar_widget.dart';
import '../widgets/hero_section_widget.dart';
import '../widgets/product_list_state_widget.dart';
import '../widgets/subscription_section_widget.dart';
import '../widgets/see_more_button_widget.dart';

class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  final ProductService _productService = ProductService();
  late Future<List<Produto>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = _productService.getProducts();
  }

  void _retryFetch() {
    setState(() {
      _productsFuture = _productService.getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarWidget(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const HeroSectionWidget(),
            const SizedBox(height: 10),
            Text(
              'Promos Especiais',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontFamily: GoogleFonts.orbitron().fontFamily,
              ),
            ),
            const SizedBox(height: 10),
            FutureBuilder<List<Produto>>(
              future: _productsFuture,
              builder: (context, snapshot) {
                return ProductListStateWidget(
                  snapshot: snapshot,
                  onRetry: _retryFetch,
                );
              },
            ),
            const SeeMoreButtonWidget(),
            const SizedBox(height: 10),
            const SubscriptionSectionWidget(),
          ],
        ),
      ),
    );
  }
}
