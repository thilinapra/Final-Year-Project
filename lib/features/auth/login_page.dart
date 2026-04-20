import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../core/theme.dart';
import '../../app_shell.dart';
import 'auth_widgets.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  static const route = '/login';
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  bool _showPassword = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Validates: must be a valid email (contains @ and .) OR a valid phone (10 digits / +94 format)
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

  void _handleLogin() {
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
            top: -50, right: -50,
            child: Container(
              width: 160, height: 160,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(67, 148, 17, 0.05), shape: BoxShape.circle),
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
                    const SizedBox(height: 32),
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
                    Text(l10n.welcomeBack,
                        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: AppColors.text)),
                    const SizedBox(height: 8),
                    Text(l10n.signInSubtitle,
                        style: TextStyle(fontSize: 16, color: AppColors.text.withOpacity(0.65))),
                    const SizedBox(height: 30),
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
                        onPressed: _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: const StadiumBorder(),
                          elevation: 0,
                        ),
                        child: Text(l10n.login,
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
                        onPressed: () => Navigator.of(context).pushNamed(SignUpPage.route),
                        child: Text(l10n.dontHaveAccount,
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
