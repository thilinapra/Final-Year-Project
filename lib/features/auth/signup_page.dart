import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../core/theme.dart';
import '../../app_shell.dart';
import 'auth_widgets.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  static const route = '/signup';
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  bool _showPassword = false;
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateName(String? v, AppLocalizations l10n) {
    if (v == null || v.trim().isEmpty) return l10n.validationRequired;
    if (v.trim().length < 2) return l10n.validationRequired;
    return null;
  }

  // Email: must contain @ and domain, OR Phone: 10 digits starting with 0 or +94
  String? _validateEmailOrPhone(String? v, AppLocalizations l10n) {
    if (v == null || v.trim().isEmpty) return l10n.validationRequired;
    final text = v.trim();
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$');
    final phoneRegex = RegExp(r'^(\+94|0)[0-9]{9}$');
    if (!emailRegex.hasMatch(text) && !phoneRegex.hasMatch(text)) {
      return l10n.validationEmail;
    }
    return null;
  }

  String? _validatePassword(String? v, AppLocalizations l10n) {
    if (v == null || v.isEmpty) return l10n.validationRequired;
    if (v.length < 6) return l10n.validationPassword;
    return null;
  }

  void _handleSignUp() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pushNamedAndRemoveUntil(AppShell.route, (r) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: -60, left: -60,
            child: Container(
              width: 180, height: 180,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(149, 183, 136, 0.10), shape: BoxShape.circle),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
                      style: IconButton.styleFrom(backgroundColor: AppColors.bg),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: 64, height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.bg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color.fromRGBO(67, 148, 17, 0.10)),
                      ),
                      child: const Icon(Icons.spa_rounded, size: 32, color: AppColors.primary),
                    ),
                    const SizedBox(height: 22),
                    Text(l10n.createAccount,
                        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: AppColors.text)),
                    const SizedBox(height: 8),
                    Text(l10n.signUpSubtitle,
                        style: TextStyle(fontSize: 16, color: AppColors.text.withOpacity(0.65))),
                    const SizedBox(height: 30),
                    AuthLabel(l10n.fullName),
                    const SizedBox(height: 8),
                    AuthInput(
                      controller: _nameController,
                      icon: Icons.person_outline_rounded,
                      hint: l10n.fullNameHint,
                      obscure: false,
                      validator: (v) => _validateName(v, l10n),
                    ),
                    const SizedBox(height: 18),
                    AuthLabel(l10n.emailOrPhone),
                    const SizedBox(height: 8),
                    AuthInput(
                      controller: _emailController,
                      icon: Icons.mail_outline_rounded,
                      hint: l10n.emailOrPhoneHint,
                      obscure: false,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => _validateEmailOrPhone(v, l10n),
                    ),
                    const SizedBox(height: 18),
                    AuthLabel(l10n.password),
                    const SizedBox(height: 8),
                    AuthInput(
                      controller: _passwordController,
                      icon: Icons.lock_outline_rounded,
                      hint: l10n.passwordHint,
                      obscure: !_showPassword,
                      validator: (v) => _validatePassword(v, l10n),
                      trailing: IconButton(
                        onPressed: () => setState(() => _showPassword = !_showPassword),
                        icon: Icon(
                          _showPassword ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                          color: AppColors.text.withOpacity(0.5), size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _handleSignUp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: const StadiumBorder(),
                          elevation: 0,
                        ),
                        child: Text(l10n.signUp,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const AuthDivider(),
                    const SizedBox(height: 20),
                    GoogleSignInButton(
                      onPressed: () => Navigator.of(context)
                          .pushNamedAndRemoveUntil(AppShell.route, (r) => false),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pushNamed(LoginPage.route),
                        child: Text(l10n.alreadyHaveAccount,
                            style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
