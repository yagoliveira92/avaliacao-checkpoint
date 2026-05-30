// lib/src/screens/cart_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import '../services/cart_service.dart';
import 'login_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _checkout(BuildContext context) async {
    final logado = await AuthService().estaLogado();

    if (!context.mounted) return;

    if (!logado) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: const Color(0xFF1A0033),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            'Login necessário',
            style: TextStyle(
              fontFamily: GoogleFonts.orbitron().fontFamily,
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          content: Text(
            'Você precisa estar logado para finalizar a compra.',
            style: TextStyle(
              fontFamily: GoogleFonts.poppins().fontFamily,
              color: Colors.white60,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancelar',
                  style: TextStyle(
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      color: Colors.white38)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF780BF7),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text('Fazer Login',
                  style:
                      TextStyle(fontFamily: GoogleFonts.poppins().fontFamily)),
            ),
          ],
        ),
      );
      return;
    }

    CartService().limpar();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pedido realizado com sucesso! 🎉',
            style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily)),
        backgroundColor: const Color(0xFF780BF7),
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cartService = CartService();

    return Scaffold(
      backgroundColor: const Color(0xFF1A0033),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A0033),
        title: Text(
          'MEU CARRINHO',
          style: TextStyle(
            fontFamily: GoogleFonts.orbitron().fontFamily,
            color: Colors.white,
            fontSize: 16,
            letterSpacing: 2,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: cartService,
        builder: (context, _) {
          if (cartService.itens.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_cart_outlined,
                      color: Colors.white12, size: 80),
                  const SizedBox(height: 16),
                  Text(
                    'Seu carrinho está vazio',
                    style: TextStyle(
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      color: Colors.white38,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cartService.itens.length,
                  itemBuilder: (_, index) {
                    final item = cartService.itens[index];
                    return Card(
                      color: const Color(0xFF2D0066),
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                item.produto.imagem,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 70,
                                  height: 70,
                                  color: const Color(0xFF1A0033),
                                  child: const Icon(
                                      Icons.image_not_supported,
                                      color: Colors.white24),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.produto.nome,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontFamily:
                                          GoogleFonts.poppins().fontFamily,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.produto.precoFormatado,
                                    style: TextStyle(
                                      fontFamily:
                                          GoogleFonts.orbitron().fontFamily,
                                      color: const Color(0xFF8FFF24),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      color: Color(0xFFFF55DF), size: 20),
                                  onPressed: () => cartService
                                      .removerProduto(item.produto.id),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _btnQuantidade(
                                      Icons.remove,
                                      () => cartService
                                          .decrementar(item.produto.id),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Text(
                                        '${item.quantidade}',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontFamily:
                                              GoogleFonts.orbitron().fontFamily,
                                        ),
                                      ),
                                    ),
                                    _btnQuantidade(
                                      Icons.add,
                                      () => cartService
                                          .incrementar(item.produto.id),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                decoration: const BoxDecoration(
                  color: Color(0xFF2D0066),
                  border: Border(
                      top: BorderSide(color: Color(0xFF780BF7), width: 1)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total (${cartService.quantidadeTotal} itens)',
                          style: TextStyle(
                            fontFamily: GoogleFonts.poppins().fontFamily,
                            color: Colors.white60,
                          ),
                        ),
                        Text(
                          'R\$ ${cartService.valorTotal.toStringAsFixed(2).replaceAll('.', ',')}',
                          style: TextStyle(
                            fontFamily: GoogleFonts.orbitron().fontFamily,
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => _checkout(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8FFF24),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text(
                          'FINALIZAR COMPRA',
                          style: TextStyle(
                            fontFamily: GoogleFonts.orbitron().fontFamily,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _btnQuantidade(IconData icone, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFF780BF7),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icone, color: Colors.white, size: 16),
      ),
    );
  }
}
