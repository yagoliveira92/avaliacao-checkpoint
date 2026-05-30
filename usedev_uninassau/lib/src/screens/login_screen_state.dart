import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/screens/login_screen.dart';
import 'package:usedev_uninassau/src/services/api_service.dart';
import 'package:usedev_uninassau/src/services/secure_storage_service.dart';
import 'package:usedev_uninassau/src/widgets/login_field_widget.dart';

class LoginScreenState extends State<LoginScreen> {
  final _apiService = ApiService();
  final _storageService = SecureStorageService();
  final _usernameController = TextEditingController(text: 'johnd');
  final _passwordController = TextEditingController(text: 'm38rmF\$');
  final _formKey = GlobalKey<FormState>();

  bool _carregando = false;
  bool _senhaVisivel = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, size: 32),
        ),
        title: Image.asset('assets/logo_usedev.png', height: 40),
        centerTitle: true,
      ),
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/banner_cta.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset('assets/hero_cta.png', height: 180),
                      const SizedBox(height: 24),
                      Text(
                        'Entrar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF8FFF24),
                          fontFamily: GoogleFonts.orbitron().fontFamily,
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Acesse sua conta UseDev',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 28),
                      LoginFieldWidget(
                        controller: _usernameController,
                        label: 'Usuario',
                        icon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Informe seu usuario';
                          }

                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      LoginFieldWidget(
                        controller: _passwordController,
                        label: 'Senha',
                        icon: Icons.lock_outline,
                        obscureText: !_senhaVisivel,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() => _senhaVisivel = !_senhaVisivel);
                          },
                          icon: Icon(
                            _senhaVisivel
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Informe sua senha';
                          }

                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _carregando ? null : _fazerLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF780BF7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: _carregando
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                'Entrar',
                                style: TextStyle(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _fazerLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _carregando = true);

    try {
      final login = await _apiService.login(
        username: _usernameController.text.trim(),
        password: _passwordController.text,
      );

      await _storageService.salvarSessao(login);
      final sessao = await _storageService.buscarSessaoValida();

      if (sessao == null) {
        throw Exception('Sessao nao foi salva corretamente.');
      }

      if (!context.mounted) return;

      messenger.showSnackBar(
        SnackBar(content: Text('Login realizado: ${login.username}')),
      );
      navigator.pop(true);
    } catch (error) {
      if (!context.mounted) return;

      messenger.showSnackBar(
        SnackBar(content: Text(_mensagemErroLogin(error))),
      );
    } finally {
      if (context.mounted) {
        setState(() => _carregando = false);
      }
    }
  }

  String _mensagemErroLogin(Object error) {
    final message = error.toString().toLowerCase();

    if (message.contains('login invalido')) {
      return 'Usuario ou senha invalidos.';
    }

    if (message.contains('salvar a sessao')) {
      return 'Login feito, mas nao foi possivel salvar a sessao.';
    }

    return 'Nao foi possivel fazer login. Tente novamente.';
  }
}
