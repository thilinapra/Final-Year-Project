import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class PrivacyPage extends StatelessWidget {
  static const route = '/privacy';
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    final title = isSinhala ? 'පෞද්ගලිකත්ව ප්‍රතිපත්තිය' : 'Privacy Policy';
    final sections = isSinhala
        ? [
            ('📦 එකතු කරන දත්ත', 'ඔබේ ගොවිතැන් ක්‍රියාකාරකම් සහ ස්ථාන දත්ත අප විසින් ගොවිතැන් නිර්දේශ ලබා දීමේ අරමුණින් සකසනු ලැබේ.'),
            ('🔐 දත්ත ආරක්ෂාව', 'ඔබේ සියලු දත්ත ආරක්ෂිතව ගබඩා කර ඇති අතර, අනවසර ප්‍රවේශය වැළැක්වීම සඳහා SSL සංකේතනය භාවිතා කෙරේ.'),
            ('🔁 දත්ත බෙදාගැනීම', 'ඔබේ අවසරය නොමැතිව ඔබේ පෞද්ගලික දත්ත කිසිදු තෙවන පාර්ශ්වයකට ලබා නොදේ.'),
            ('⚙️ ඔබේ අයිතිවාසිකම්', 'ඔබට ඔබේ දත්ත ප්‍රවේශ කිරීමට, නිවැරදි කිරීමට, හෝ මකා දැමීමට ඕනෑ ඕවේලාවක ඉල්ලීමක් කළ හැකිය.'),
            ('📩 සම්බන්ධ වන්න', 'ඕනෑම පෞද්ගලිකත්ව ගැටලුවක් සඳහා privacy@agrismart.lk හරහා අප හා සම්බන්ධ වන්න.'),
          ]
        : [
            ('📦 Data We Collect', 'We collect your farming activity and location data to provide personalized agricultural recommendations.'),
            ('🔐 Data Security', 'All your data is stored securely using SSL encryption to prevent unauthorized access.'),
            ('🔁 Data Sharing', 'Your personal data is never shared with any third party without your explicit consent.'),
            ('⚙️ Your Rights', 'You may request access to, correction of, or deletion of your data at any time.'),
            ('📩 Contact Us', 'For any privacy concerns, reach us at privacy@agrismart.lk'),
          ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF439411), Color(0xFF95B788)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.shield_rounded, color: Colors.white, size: 40),
                const SizedBox(height: 12),
                Text(
                  isSinhala ? 'ඔබේ පෞද්ගලිකත්වය ආරක්ෂා කිරීම' : 'Your Privacy Matters',
                  style: const TextStyle(
                      color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Text(
                  isSinhala
                      ? 'AgriSmart හිදී ඔබේ දත්ත ආරක්ෂා කිරීම අපේ ප්‍රමුඛතාවයයි.'
                      : 'At AgriSmart, protecting your data is our top priority.',
                  style: const TextStyle(color: Colors.white70, height: 1.4),
                ),
              ],
            ),
          ),
          for (final s in sections)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.$1,
                      style: const TextStyle(
                          fontWeight: FontWeight.w900, color: AppColors.text, fontSize: 15)),
                  const SizedBox(height: 8),
                  Text(s.$2,
                      style: TextStyle(color: AppColors.text.withOpacity(0.75), height: 1.5)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
