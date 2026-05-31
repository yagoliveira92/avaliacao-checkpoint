import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/services/newsletter_service.dart';

class SubscriptionSectionWidget extends StatefulWidget {
  const SubscriptionSectionWidget({super.key});

  @override
  State<SubscriptionSectionWidget> createState() =>
      _SubscriptionSectionWidgetState();
}

class _SubscriptionSectionWidgetState extends State<SubscriptionSectionWidget> {
  static const Color _sectionColor = Color(0xFF8FFF24);
  static const Color _fieldBorderColor = Color(0xFF525252);

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final NewsletterService _newsletterService = NewsletterService();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu email';
    }
    final email = value.trim();
    if (!email.contains('@') || !email.contains('.')) {
      return 'Informe um email válido';
    }
    return null;
  }

  Future<void> _subscribe() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      await _newsletterService.subscribe(_emailController.text);

      if (!mounted) return;

      _emailController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Cadastro realizado! Você receberá nossas novidades em breve.',
            style: TextStyle(fontFamily: GoogleFonts.poppins().fontFamily),
          ),
          backgroundColor: const Color(0xFF780BF7),
        ),
      );
    } on NewsletterException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível cadastrar. Tente novamente.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final orbitron = GoogleFonts.orbitron().fontFamily;
    final poppins = GoogleFonts.poppins().fontFamily;

    return DecoratedBox(
      decoration: const BoxDecoration(color: _sectionColor),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20,
            children: [
              Text(
                'Inscreva-se para ganhar descontos!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: orbitron,
                ),
              ),
              Text(
                'Cadastre seu e-mail, receba novidades e descontos '
                'imperdíveis antes de todo mundo!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: poppins,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.2,
                    fontFamily: poppins,
                  ),
                  enabled: !_isSubmitting,
                  onFieldSubmitted: (_) => _subscribe(),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: 'Digite seu melhor endereço de e-mail',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontFamily: poppins,
                      color: Colors.black.withValues(alpha: 0.45),
                    ),
                    filled: true,
                    fillColor: _sectionColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: const BorderSide(
                        color: _fieldBorderColor,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: const BorderSide(
                        color: _fieldBorderColor,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: const BorderSide(
                        color: _fieldBorderColor,
                        width: 1,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: const BorderSide(color: Colors.red, width: 1),
                    ),
                  ),
                  validator: _validateEmail,
                ),
              ),
              Center(
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _subscribe,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF780BF7),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Inscrever',
                          style: TextStyle(
                            fontFamily: poppins,
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),


class SubscriptionSectionWidget extends StatelessWidget {
  const SubscriptionSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: Color(0xFF8FFF24)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 20,
          children: [
            Text(
              'Inscreva-se para ganhar descontos!',
              textAlign: .center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: .bold,
                fontFamily: GoogleFonts.orbitron().fontFamily,
              ),
            ),
            Text(
              'Cadastre seu email, receba novidades e descontos imperdíveis antes de todo mundo!',
              textAlign: .center,
              style: TextStyle(
                fontSize: 18,
                fontFamily: GoogleFonts.poppins().fontFamily,
              ),
            ),
            TextField(
              keyboardType: .emailAddress,
              decoration: InputDecoration(
                hintText: 'Digite seu melhor endereço de email',

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide(color: Color(0xFFDDDDDD)),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF780BF7),
                padding: .symmetric(horizontal: 20, vertical: 15),
              ),
              child: Text(
                'Inscrever',
                style: TextStyle(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: .bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
