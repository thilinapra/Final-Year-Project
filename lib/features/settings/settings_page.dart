import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../core/theme.dart';
import '../../core/widgets/top_nav.dart';
import '../notifications/notifications_page.dart';
import '../profile/profile_page.dart';
import '../auth/start_page.dart';
import '../../core/locale_provider.dart';
import 'package:provider/provider.dart';
import 'privacy_page.dart';
import 'help_support_page.dart';
import 'about_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();

    final items = [
      (
        '${l10n.language} (${localeProvider.isSinhala ? 'සිංහල' : 'English'})',
        Icons.translate_rounded,
        () => localeProvider.toggleLocale()
      ),
      (l10n.privacy, Icons.lock_outline_rounded,
          () => Navigator.of(context).pushNamed(PrivacyPage.route)),
      (l10n.helpSupport, Icons.help_outline_rounded,
          () => Navigator.of(context).pushNamed(HelpSupportPage.route)),
      (l10n.about, Icons.info_outline_rounded,
          () => Navigator.of(context).pushNamed(AboutPage.route)),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          TopNav(
            onNotificationTap: () => Navigator.of(context).pushNamed(NotificationsPage.route),
            onProfileTap: () => Navigator.of(context).pushNamed(ProfilePage.route),
            title: l10n.settingsTitle,
            subtitle: l10n.settingsSubtitle,
            showSearch: false,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                for (final it in items)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
                    ),
                    child: ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(149, 183, 136, 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(it.$2, color: AppColors.primary),
                      ),
                      title: Text(
                        it.$1,
                        style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.text),
                      onTap: it.$3,
                    ),
                  ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(StartPage.route, (r) => false),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: const BorderSide(color: AppColors.danger),
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.logout_rounded),
                    label: Text(l10n.logout, style: const TextStyle(fontWeight: FontWeight.w900)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
