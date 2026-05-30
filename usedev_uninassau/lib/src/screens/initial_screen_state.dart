import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/models/auth_session_model.dart';
import 'package:usedev_uninassau/src/models/product_model.dart';
import 'package:usedev_uninassau/src/screens/initial_screen.dart';
import 'package:usedev_uninassau/src/screens/login_screen.dart';
import 'package:usedev_uninassau/src/screens/product_details_screen.dart';
import 'package:usedev_uninassau/src/services/api_service.dart';
import 'package:usedev_uninassau/src/services/secure_storage_service.dart';
import 'package:usedev_uninassau/src/widgets/cart_button_widget.dart';
import 'package:usedev_uninassau/src/widgets/hero_section_widget.dart';
import 'package:usedev_uninassau/src/widgets/product_card_widget.dart';
import 'package:usedev_uninassau/src/widgets/subscription_section_widget.dart';

class InitialScreenState extends State<InitialScreen> {
  final ApiService _apiService = ApiService();
  final SecureStorageService _storageService = SecureStorageService();
  late final Future<List<ProductModel>> _produtosFuture;
  AuthSessionModel? _sessao;
  bool _carregandoSessao = true;

  @override
  void initState() {
    super.initState();
    _produtosFuture = _apiService.getProdutos();
    _carregarSessao();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu, size: 40),
        title: Image.asset('assets/logo_usedev.png', height: 40),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _carregandoSessao ? null : _abrirAreaUsuario,
            icon: _carregandoSessao
                ? const SizedBox(
                    height: 28,
                    width: 28,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    _sessao == null
                        ? Icons.person_outline
                        : Icons.account_circle,
                    size: 40,
                  ),
          ),
          SizedBox(width: 10),
          CartButtonWidget(),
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
              future: _produtosFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      'Nao foi possivel carregar os produtos.',
                      textAlign: .center,
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                      ),
                    ),
                  );
                }

                final produtos = snapshot.data ?? [];

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: produtos.length,
                  itemBuilder: (context, index) {
                    final produto = produtos[index];

                    return ProductCardWidget(
                      nome: produto.nome,
                      url: produto.url,
                      preco: produto.precoFormatado,
                      onOpenDetails: () => _abrirDetalhesProduto(produto),
                    );
                  },
                );
              },
            ),
            SubscriptionSectionWidget(),
          ],
        ),
      ),
    );
  }

  Future<void> _abrirDetalhesProduto(ProductModel produto) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => ProductDetailsScreen(product: produto),
      ),
    );
  }

  Future<void> _carregarSessao() async {
    try {
      final sessao = await _storageService.buscarSessaoValida();

      if (!mounted) return;

      setState(() => _sessao = sessao);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nao foi possivel carregar a sessao.')),
      );
    } finally {
      if (mounted) {
        setState(() => _carregandoSessao = false);
      }
    }
  }

  Future<void> _abrirAreaUsuario() async {
    if (_sessao == null) {
      final fezLogin = await Navigator.push<bool>(
        context,
        MaterialPageRoute<bool>(builder: (context) => const LoginScreen()),
      );

      if (!context.mounted) return;

      if (fezLogin == true) {
        await _carregarSessao();
      }

      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final sessao = _sessao!;

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                sessao.username,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: GoogleFonts.orbitron().fontFamily,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Sessao valida ate ${_formatarData(sessao.expiresAt)}',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton.icon(
                onPressed: () async {
                  final navigator = Navigator.of(context);

                  await _storageService.removerSessao();

                  if (!context.mounted) return;

                  setState(() => _sessao = null);
                  navigator.pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF780BF7),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                icon: const Icon(Icons.logout),
                label: Text(
                  'Sair',
                  style: TextStyle(
                    fontFamily: GoogleFonts.poppins().fontFamily,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatarData(DateTime data) {
    final dia = data.day.toString().padLeft(2, '0');
    final mes = data.month.toString().padLeft(2, '0');
    final ano = data.year.toString();
    final hora = data.hour.toString().padLeft(2, '0');
    final minuto = data.minute.toString().padLeft(2, '0');

    return '$dia/$mes/$ano $hora:$minuto';
  }
}
