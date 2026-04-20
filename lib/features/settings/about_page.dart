import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class AboutPage extends StatelessWidget {
  static const route = '/about';
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    final title = isSinhala ? 'අප ගැන' : 'About AgriSmart';

    final items = isSinhala
        ? [
            ('🌱 අපේ දැක්ම', 'ශ්‍රී ලාංකික ගොවීන් සඳහා ස්මාර්ට් ගොවිතැන් තාක්ෂණය ලබා දීම.'),
            ('🚀 අපේ මෙහෙවර', 'නවීන තාක්ෂණය හරහා ගොවිතැන් ආදායම සහ අස්වැන්න වැඩි කිරීම.'),
            ('👨‍🌾 ගොවීන්ගේ ස්ථාන', 'ශ්‍රී ලංකාව පුරා ගොවීන් 50,000+ ට සේවය සපයන්නෙමු.'),
            ('📅 ආරම්භය', '2024 දී ආරම්භ වූ AgriSmart ශ්‍රී ලංකාවේ ප්‍රමුඛ ගොවිතැන් යෙදුමකි.'),
          ]
        : [
            ('🌱 Our Vision', 'To bring smart farming technology to every Sri Lankan farmer.'),
            ('🚀 Our Mission', 'To increase farming income and crop yield through modern technology.'),
            ('👨‍🌾 Farmers Served', 'We serve 50,000+ farmers across Sri Lanka.'),
            ('📅 Founded', 'AgriSmart was launched in 2024 as Sri Lanka\'s premier farming app.'),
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
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
              boxShadow: const [
                BoxShadow(
                    color: Color.fromRGBO(67, 148, 17, 0.06), blurRadius: 40, offset: Offset(0, 12))
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(Icons.spa_rounded, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 16),
                const Text('AgriSmart',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.primary)),
                const SizedBox(height: 6),
                Text(
                  isSinhala ? 'සංස්කරණය v1.0.0' : 'Version 1.0.0',
                  style: TextStyle(color: AppColors.text.withOpacity(0.6)),
                ),
                const SizedBox(height: 12),
                Text(
                  isSinhala
                      ? 'ශ්‍රී ලාංකික ගොවීන් සඳහා ගොවිතැන් කළමනාකරණ යෙදුම'
                      : 'The complete farm management app for Sri Lankan farmers',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.text.withOpacity(0.75), height: 1.4),
                ),
              ],
            ),
          ),
          for (final it in items)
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
                  Text(it.$1,
                      style: const TextStyle(
                          fontWeight: FontWeight.w900, color: AppColors.text, fontSize: 15)),
                  const SizedBox(height: 8),
                  Text(it.$2,
                      style: TextStyle(color: AppColors.text.withOpacity(0.75), height: 1.5)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
