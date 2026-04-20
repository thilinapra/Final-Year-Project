import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';
import 'login_page.dart';
import 'signup_page.dart';

class StartPage extends StatelessWidget {
  static const route = '/';
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Positioned(
            top: -20, left: -60,
            child: _Blob(size: 288, color: const Color.fromRGBO(67, 148, 17, 0.04)),
          ),
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.20, right: -80,
            child: _Blob(size: 320, color: const Color.fromRGBO(149, 183, 136, 0.06)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 52),
                          const _Logo(),
                          const SizedBox(height: 22),
                          const _IllustrationCard(),
                          const SizedBox(height: 22),
                          _TitleBlock(l10n),
                          const SizedBox(height: 18),
                          _FeaturePills(l10n),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _PrimaryButton(
                    label: l10n.login,
                    onTap: () => Navigator.of(context).pushNamed(LoginPage.route),
                  ),
                  const SizedBox(height: 12),
                  _SecondaryButton(
                    label: l10n.signUp,
                    onTap: () => Navigator.of(context).pushNamed(SignUpPage.route),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
          // Language Toggle - Moved to end to be on top of everything
          Positioned(
            top: 48,
            right: 20,
            child: SafeArea(
              child: TextButton.icon(
                onPressed: () {
                  print('Language toggle clicked! Current: ${localeProvider.locale.languageCode}');
                  localeProvider.toggleLocale();
                },
                icon: const Icon(Icons.translate, color: AppColors.primary, size: 18),
                label: Text(
                  localeProvider.isSinhala ? 'English' : 'සිංහල',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  elevation: 4, // Add elevation to make it look clickable
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  final double size;
  final Color color;
  const _Blob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Transform.rotate(
              angle: 0.10,
              child: Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(67, 148, 17, 0.25),
                      blurRadius: 48,
                      offset: Offset(0, 16),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(Icons.spa_rounded, size: 52, color: Colors.white),
                ),
              ),
            ),
            Positioned(
              top: -12, right: -12,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.08), blurRadius: 16, offset: Offset(0, 8)),
                  ],
                  border: Border.all(color: const Color.fromRGBO(67, 148, 17, 0.10)),
                ),
                alignment: Alignment.center,
                child: const Text('🌱', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text('AgriSmart',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.primary)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 32, height: 2,
                decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(999))),
            const SizedBox(width: 10),
            Text(
              l10n.smartFarming.toUpperCase(),
              style: TextStyle(
                fontSize: 11, letterSpacing: 2.5, fontWeight: FontWeight.w700,
                color: AppColors.text.withOpacity(0.9),
              ),
            ),
            const SizedBox(width: 10),
            Container(width: 32, height: 2,
                decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(999))),
          ],
        )
      ],
    );
  }
}

class _IllustrationCard extends StatelessWidget {
  const _IllustrationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 300),
      height: 225,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(36),
        boxShadow: const [
          BoxShadow(color: Color.fromRGBO(67, 148, 17, 0.06), blurRadius: 60, offset: Offset(0, 20)),
        ],
        border: Border.all(color: const Color.fromRGBO(67, 148, 17, 0.06)),
      ),
      child: Stack(
        children: const [
          Positioned.fill(child: _GradientBg()),
          Positioned(top: 46, left: 40, child: Text('🌾', style: TextStyle(fontSize: 56))),
          Positioned(top: 30, right: 40, child: Text('☀️', style: TextStyle(fontSize: 46))),
          Positioned(bottom: 38, left: 70, child: Text('🚜', style: TextStyle(fontSize: 46))),
          Positioned(bottom: 44, right: 52, child: Text('🌽', style: TextStyle(fontSize: 40))),
        ],
      ),
    );
  }
}

class _GradientBg extends StatelessWidget {
  const _GradientBg();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.bg,
            Colors.white,
            const Color.fromRGBO(149, 183, 136, 0.08),
          ],
        ),
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  final AppLocalizations l10n;
  const _TitleBlock(this.l10n);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${l10n.farmSmarter}\n',
                style: const TextStyle(color: AppColors.text),
              ),
              TextSpan(
                text: l10n.growBetter,
                style: const TextStyle(color: AppColors.primary),
              ),
            ],
          ),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, height: 1.1),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.appTagline,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, height: 1.45, color: AppColors.text.withOpacity(0.7)),
        ),
      ],
    );
  }
}

class _FeaturePills extends StatelessWidget {
  final AppLocalizations l10n;
  const _FeaturePills(this.l10n);

  @override
  Widget build(BuildContext context) {
    final items = [
      ('🌱', l10n.crops),
      ('⛅', l10n.weather),
      ('📊', l10n.price),
      ('🛒', l10n.market),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: items.map((e) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: const Color.fromRGBO(67, 148, 17, 0.08)),
          boxShadow: const [
            BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.04), blurRadius: 10, offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(e.$1),
            const SizedBox(width: 6),
            Text(e.$2,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary)),
          ],
        ),
      )).toList(),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: const StadiumBorder(),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_right_alt_rounded, size: 22),
          ],
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _SecondaryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: const StadiumBorder(),
          side: const BorderSide(color: AppColors.primary, width: 2),
        ),
        child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
      ),
    );
  }
}
