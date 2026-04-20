import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';

import 'core/app_state.dart';
import 'core/locale_provider.dart';
import 'core/theme.dart';
import 'app_shell.dart';
import 'features/auth/start_page.dart';
import 'features/auth/login_page.dart';
import 'features/auth/signup_page.dart';
import 'features/profile/profile_page.dart';
import 'features/profile/edit_profile_page.dart';
import 'features/profile/my_crops_page.dart';
import 'features/cart/cart_page.dart';
import 'features/home/vegetable_detail_page.dart';
import 'features/home/models.dart' as home_models;
import 'features/notifications/notifications_page.dart';
import 'features/settings/privacy_page.dart';
import 'features/settings/help_support_page.dart';
import 'features/settings/about_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: const FarmSmartApp(),
    ),
  );
}

class FarmSmartApp extends StatelessWidget {
  const FarmSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      fontFamilyFallback: const ['NotoSansSinhala'],
      textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme).apply(
        bodyColor: AppColors.text,
        displayColor: AppColors.text,
        fontFamilyFallback: ['NotoSansSinhala'],
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgriSmart',
      locale: localeProvider.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: base.copyWith(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: AppColors.text,
        ),
      ),
      initialRoute: StartPage.route,
      routes: {
        StartPage.route: (_) => const StartPage(),
        LoginPage.route: (_) => const LoginPage(),
        SignUpPage.route: (_) => const SignUpPage(),
        AppShell.route: (_) => const AppShell(),
        NotificationsPage.route: (_) => const NotificationsPage(),
        ProfilePage.route: (_) => const ProfilePage(),
        EditProfilePage.route: (_) => const EditProfilePage(),
        MyCropsPage.route: (_) => const MyCropsPage(),
        CartPage.route: (_) => const CartPage(),
        PrivacyPage.route: (_) => const PrivacyPage(),
        HelpSupportPage.route: (_) => const HelpSupportPage(),
        AboutPage.route: (_) => const AboutPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == VegetableDetailPage.route) {
          final veg = settings.arguments as home_models.VegetableVM?;
          return MaterialPageRoute(builder: (_) => VegetableDetailPage(vegetable: veg));
        }
        return null;
      },
    );
  }
}
