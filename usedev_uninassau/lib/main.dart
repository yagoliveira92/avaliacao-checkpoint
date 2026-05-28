import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/screens/initial_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UseDev',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF780BF7)),
        textTheme: TextTheme(
          bodyMedium: GoogleFonts.poppins(),
          titleLarge: GoogleFonts.orbitron(),
        ),
        useMaterial3: true,
      ),
      home: const InitialScreen(),
    );
  }
}
