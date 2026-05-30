import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductDetailsInfoWidget extends StatelessWidget {
  final String nome;
  final double preco;
  final String descricao;

  const ProductDetailsInfoWidget({
    required this.nome,
    required this.preco,
    required this.descricao,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nome,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              fontFamily: GoogleFonts.orbitron().fontFamily,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'R\$ ${preco.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.black,
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
          const SizedBox(height: 30),
          Text(
            descricao,
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[800],
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}
