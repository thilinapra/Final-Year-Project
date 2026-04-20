import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class DecisionsPage extends StatelessWidget {
  const DecisionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    final cardsEn = const [
      ('Irrigation',   'Based on soil moisture and forecast, water your crops in the evening.', '💧'),
      ('Fertilizer',   'Apply compost this week to improve soil health and crop yield.',         '🌿'),
      ('Pest Control', 'Inspect leaves for aphids; use neem spray if needed.',                  '🐛'),
      ('Harvest',      'Tomatoes are nearing maturity — plan harvest in 3-5 days.',             '🧺'),
    ];

    final cardsSi = const [
      ('වාරිමාර්ගය',    'සවස් වරුවේ බෝගවලට ජලය දෙන්න.',        '💧'),
      ('පොහොර',         'මේ සතියේ කොම්පෝස්ට් යොදන්න.',           '🌿'),
      ('පළිබෝධ පාලනය', 'නිම් ස්ප්‍රේ භාවිතා කරන්න.',             '🐛'),
      ('අස්වැන්නකොටා', 'දින 3-5 කින් අස්වැන්නට සැලසුම් කරන්න.', '🧺'),
    ];

    final cards = isSinhala ? cardsSi : cardsEn;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l10n.decisions, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cards.length,
        itemBuilder: (context, i) {
          final c = cards[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: const BoxDecoration(
                      color: Color.fromRGBO(149, 183, 136, 0.10), shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text(c.$3, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.$1,
                          style: const TextStyle(
                              fontWeight: FontWeight.w900, color: AppColors.text, fontSize: 16)),
                      const SizedBox(height: 6),
                      Text(c.$2,
                          style: TextStyle(color: AppColors.text.withOpacity(0.75), height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
