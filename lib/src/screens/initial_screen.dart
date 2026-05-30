// lib/src/screens/initial_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/produto_model.dart';
import '../services/auth_service.dart';
import '../services/cart_service.dart';
import '../services/produto_service.dart';
import '../widgets/hero_section_widget.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/subscription_section_widget.dart';
import 'cart_screen.dart';
import 'login_screen.dart';

class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  final _produtoService = ProdutoService();
  final _authService = AuthService();
  final _cartService = CartService();

  List<Produto> _produtos = [];
  bool _carregando = true;
  String? _erro;
  bool _logado = false;
  String _username = '';

  @override
  void initState() {
    super.initState();
    _inicializar();
  }

  Future<void> _inicializar() async {
    _logado = await _authService.estaLogado();
    _username = await _authService.getUsername() ?? '';
    await _carregarProdutos();
  }

  Future<void> _carregarProdutos() async {
    setState(() {
      _carregando = true;
      _erro = null;
    });

    try {
      final produtos = await _produtoService.getProdutos(limit: 10);
      if (!mounted) return;
      setState(() {
        _produtos = produtos;
        _carregando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _erro = e.toString().replaceAll('Exception: ', '');
        _carregando = false;
      });
    }
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D001A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A0033),
        elevation: 0,
        leading: const Icon(Icons.menu, size: 30, color: Colors.white),
        title: Text(
          'USEDEV',
          style: TextStyle(
            fontFamily: GoogleFonts.orbitron().fontFamily,
            color: const Color(0xFF8FFF24),
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
        actions: [
          if (_logado)
            PopupMenuButton<String>(
              icon: const Icon(Icons.person, color: Color(0xFF8FFF24)),
              color: const Color(0xFF2D0066),
              onSelected: (v) {
                if (v == 'logout') _logout();
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  enabled: false,
                  child: Text(
                    _username,
                    style: TextStyle(
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      color: Colors.white60,
                      fontSize: 13,
                    ),
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: [
                      const Icon(Icons.logout,
                          color: Color(0xFFFF55DF), size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Sair',
                        style: TextStyle(
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          color: const Color(0xFFFF55DF),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          else
            IconButton(
              icon:
                  const Icon(Icons.person_outline, color: Colors.white, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ).then((_) => _inicializar());
              },
            ),
          ListenableBuilder(
            listenable: _cartService,
            builder: (context, _) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart_outlined,
                        color: Colors.white, size: 28),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartScreen()),
                      );
                    },
                  ),
                  if (_cartService.quantidadeTotal > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF55DF),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${_cartService.quantidadeTotal}',
                          style: TextStyle(
                            fontFamily: GoogleFonts.poppins().fontFamily,
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const HeroSectionWidget(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Promos Especiais',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  fontFamily: GoogleFonts.orbitron().fontFamily,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_carregando)
              const Padding(
                padding: EdgeInsets.all(40),
                child: Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF8FFF24),
                  ),
                ),
              )
            else if (_erro != null)
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.wifi_off_rounded,
                        color: Colors.white24, size: 50),
                    const SizedBox(height: 12),
                    Text(
                      _erro!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        color: Colors.white38,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _carregarProdutos,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF780BF7),
                        foregroundColor: Colors.white,
                      ),
                      child: Text('Tentar novamente',
                          style: TextStyle(
                              fontFamily: GoogleFonts.poppins().fontFamily)),
                    ),
                  ],
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _produtos.length,
                itemBuilder: (context, index) =>
                    ProductCardWidget(produto: _produtos[index]),
              ),
            const SizedBox(height: 24),
            const SubscriptionSectionWidget(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
