import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/models/user_model.dart';
import 'package:usedev_uninassau/src/screens/login_screen.dart';

class AuthScope extends InheritedWidget {
  const AuthScope({
    required this.currentUser,
    required this.isLoading,
    required this.login,
    required this.register,
    required this.logout,
    required super.child,
    super.key,
  });

  final UserModel? currentUser;
  final bool isLoading;
  final Future<bool> Function(String email, String password) login;
  final Future<bool> Function(String name, String email, String password)
      register;
  final Future<void> Function() logout;

  bool get isLoggedIn => currentUser != null;

  static Future<bool> requireLogin(BuildContext context) async {
    final scope = of(context);
    if (scope.isLoggedIn) return true;

    final shouldLogin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          'Acesso necessário',
          style: TextStyle(fontFamily: GoogleFonts.orbitron().fontFamily),
        ),
        content: Text(
          'Você precisa estar logado ou criar uma conta para continuar sua compra.',
          style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancelar',
              style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF780BF7),
            ),
            child: Text(
              'Fazer Login',
              style: TextStyle(
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );

    if (shouldLogin != true || !context.mounted) return false;

    final loggedIn = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => const LoginScreen()),
    );

    return loggedIn == true;
  }

  static AuthScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AuthScope>();
    assert(scope != null, 'AuthScope não encontrado na árvore de widgets');
    return scope!;
  }

  @override
  bool updateShouldNotify(AuthScope oldWidget) {
    return currentUser != oldWidget.currentUser ||
        isLoading != oldWidget.isLoading;
  }
}
