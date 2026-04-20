import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets/top_nav.dart';
import '../notifications/notifications_page.dart';
import '../profile/profile_page.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    final newsEn = const [
      ('New drought-resistant rice variety released',
       'Agriculture department announces a new seed variety for dry zone farming.',
       '📰'),
      ('Tips to reduce fertilizer costs',
       'Use composting and soil testing to optimize fertilizer use.',
       '🌿'),
      ('Market prices stabilize after holiday demand',
       'Wholesale market sees steady supply from local farmers.',
       '📈'),
      ('Government extends subsidy for small farmers',
       'New scheme covers seeds, tools and training programs.',
       '🏛️'),
    ];

    final newsSi = const [
      ('නව නියඟ-ප්‍රතිරෝධී වී ප්‍රභේදයක් නිකුත් කෙරේ',
       'වියළි කලාප ගොවිතැන සඳහා නව බීජ ප්‍රභේදයක් කෘෂිකර්ම දෙපාර්තමේන්තුව නිවේදනය කරයි.',
       '📰'),
      ('පොහොර වියදම් අඩු කිරීමේ ඉඟි',
       'පොහොර ප්‍රශස්ත කිරීමට කොම්පෝස්ට් සහ පස් පරීක්ෂා කිරීම භාවිතා කරන්න.',
       '🌿'),
      ('නිවාඩු ඉල්ලුමෙන් පසු වෙළඳපල මිල ස්ථාවර වේ',
       'දේශීය ගොවීන්ගෙන් ස්ථාවර සැපයුමක් තොග වෙළඳපලේ දැකිය හැක.',
       '📈'),
      ('රජය කුඩා ගොවීන් සඳහා සහනාධාරය දීර්ඝ කරයි',
       'නව යෝජනා ක්‍රමය බීජ, මෙවලම් සහ පුහුණු වැඩසටහන් ආවරණය කරයි.',
       '🏛️'),
    ];

    final items = isSinhala ? newsSi : newsEn;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          TopNav(
            onNotificationTap: () => Navigator.of(context).pushNamed(NotificationsPage.route),
            onProfileTap: () => Navigator.of(context).pushNamed(ProfilePage.route),
            title: l10n.newsTitle,
            subtitle: l10n.newsSubtitle,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                for (final n in items)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
                      boxShadow: const [
                        BoxShadow(
                            color: Color.fromRGBO(89, 153, 146, 0.06),
                            blurRadius: 18,
                            offset: Offset(0, 6))
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: const BoxDecoration(
                              color: Color.fromRGBO(149, 183, 136, 0.10), shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Text(n.$3, style: const TextStyle(fontSize: 18)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(n.$1,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w900, color: AppColors.text)),
                              const SizedBox(height: 6),
                              Text(n.$2,
                                  style: TextStyle(
                                      color: AppColors.text.withOpacity(0.75), height: 1.35)),
                            ],
                          ),
                        ),
                      ],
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
