import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SeeMoreButtonWidget extends StatelessWidget {
  const SeeMoreButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: ElevatedButton(
        onPressed: () {
          // Ação para ver mais produtos
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6200EE), // Roxo conforme solicitado
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: Text(
          'Ver mais',
          style: TextStyle(
            fontFamily: GoogleFonts.orbitron().fontFamily,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
