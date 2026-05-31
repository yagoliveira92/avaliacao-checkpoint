import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/screens/login_screen.dart';
import 'package:usedev_uninassau/src/widgets/auth_scope.dart';

class ProfileIconButton extends StatelessWidget {
  const ProfileIconButton({super.key});

  static const BorderRadius _barRadius = BorderRadius.only(
    topLeft: Radius.circular(20),
    topRight: Radius.circular(20),
    bottomLeft: Radius.zero,
    bottomRight: Radius.zero,
  );

  Future<void> _logout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          'Sair',
          style: TextStyle(fontFamily: GoogleFonts.orbitron().fontFamily),
        ),
        content: Text(
          'Deseja realmente sair?',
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
              'Confirmar',
              style: TextStyle(
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await AuthScope.of(context).logout();
    }
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  void _showFloatingBar(BuildContext context) {
    final auth = AuthScope.of(context);
    final isLoggedIn = auth.isLoggedIn;
    final poppins = GoogleFonts.poppins().fontFamily;
    final icon = isLoggedIn ? Icons.logout : Icons.login;
    final label = isLoggedIn ? 'Sair' : 'Entrar';

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.25),
      isDismissible: true,
      enableDrag: false,
      useSafeArea: false,
      builder: (sheetContext) {
        final bottomInset = MediaQuery.of(sheetContext).padding.bottom;

        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Material(
              color: Colors.white,
              elevation: 4,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: _barRadius,
                side: BorderSide(color: Colors.grey.shade200),
              ),
              child: InkWell(
                borderRadius: _barRadius,
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  if (!context.mounted) return;
                  if (isLoggedIn) {
                    _logout(context);
                  } else {
                    _openLogin(context);
                  }
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(24, 18, 24, 18 + bottomInset),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 22, color: Colors.black87),
                        const SizedBox(width: 10),
                        Text(
                          label,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            fontFamily: poppins,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      icon: const Icon(Icons.person_outline, size: 40),
      onPressed: () => _showFloatingBar(context),
    );
  }
}
