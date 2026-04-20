import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class PricePage extends StatelessWidget {
  const PricePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    final pricesEn = const [
      ('Tomato',  60,  '+8%', '🍅'),
      ('Onion',   75,  '-3%', '🧅'),
      ('Potato',  50,  '+1%', '🥔'),
      ('Carrot',  85,  '+5%', '🥕'),
      ('Chili',   150, '+2%', '🌶️'),
      ('Brinjal', 120, '-2%', '🍆'),
      ('Cabbage', 45,  '+3%', '🥬'),
    ];

    final pricesSi = const [
      ('තක්කාලි',  60,  '+8%', '🍅'),
      ('ළූණු',     75,  '-3%', '🧅'),
      ('ආලු',      50,  '+1%', '🥔'),
      ('කැරට්',    85,  '+5%', '🥕'),
      ('මිරිස්',   150, '+2%', '🌶️'),
      ('වම්බටු',   120, '-2%', '🍆'),
      ('ගෝවා',     45,  '+3%', '🥬'),
    ];

    final prices = isSinhala ? pricesSi : pricesEn;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l10n.price, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: prices.length,
        itemBuilder: (context, i) {
          final p = prices[i];
          final up = p.$3.startsWith('+');
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
              boxShadow: const [
                BoxShadow(
                    color: Color.fromRGBO(89, 153, 146, 0.06), blurRadius: 18, offset: Offset(0, 6))
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: const BoxDecoration(
                      color: Color.fromRGBO(149, 183, 136, 0.10), shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text(p.$4, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(p.$1,
                      style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                ),
                Text('Rs ${p.$2}/kg',
                    style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary)),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: up
                        ? const Color.fromRGBO(67, 148, 17, 0.12)
                        : const Color.fromRGBO(239, 68, 68, 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    p.$3,
                    style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: up ? AppColors.primary : AppColors.danger),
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
