import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';
import '../constants/dimens.dart';
import '../constants/strings.dart';

class LoginScreen extends StatefulWidget {
  final bool showCheckoutWarning;
  const LoginScreen({super.key, this.showCheckoutWarning = false});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: AppDimens.elevation,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.black,
            size: AppDimens.iconS,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset('assets/logo_usedev.png', height: 40),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.paddingXL),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppDimens.paddingXXL),
              Text(
                AppStrings.login,
                textAlign: TextAlign.center,
                style: GoogleFonts.orbitron(
                  fontSize: AppDimens.fontXXXL,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              if (widget.showCheckoutWarning) ...[
                const SizedBox(height: AppDimens.paddingL),
                _buildWarningBanner(),
              ],
              const SizedBox(height: AppDimens.paddingXXL),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: AppStrings.email,
                  hintText: AppStrings.emailHint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimens.radiusXL),
                  ),
                  prefixIcon: const Icon(Icons.email_outlined, color: AppColors.primary),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira seu e-mail';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimens.paddingL),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: AppStrings.senha,
                  hintText: AppStrings.senhaHint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimens.radiusXL),
                  ),
                  prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira sua senha';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimens.paddingXXL),
              SizedBox(
                height: AppDimens.buttonHeight,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Lógica de login
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF780BF7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimens.radiusXL),
                    ),
                  ),
                  child: Text(
                    AppStrings.entrar,
                    style: GoogleFonts.poppins(
                      fontSize: AppDimens.fontL,
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWarningBanner() {
    return Container(
      padding: const EdgeInsets.all(AppDimens.paddingM),
      decoration: BoxDecoration(
        color: Colors.amber.shade100,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        border: Border.all(color: Colors.amber.shade800),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              AppStrings.loginAvisoCheckout,
              style: GoogleFonts.poppins(
                fontSize: AppDimens.fontM,
                color: Colors.amber.shade900,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
