import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class NotificationsPage extends StatelessWidget {
  static const route = '/notifications';
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isSinhala = context.watch<LocaleProvider>().isSinhala;
    final l10n = AppLocalizations.of(context)!;

    final itemsEn = const [
      ('Weather Alert',  'Heavy rain expected tomorrow. Plan irrigation accordingly.', '⛅'),
      ('Market Update',  'Tomato prices increased by 12% today.',                      '📈'),
      ('Crop Tip',       'Apply mulch to retain soil moisture during dry spells.',     '🌿'),
      ('Pest Warning',   'Aphid activity detected in your region. Inspect crops.',     '🐛'),
    ];

    final itemsSi = const [
      ('කාලගුණ අනතුරු ඇඟවීම', 'හෙට දැඩි වැසි අපේක්ෂිතයි. ඒ අනුව වාරිමාර්ගය සැලසුම් කරන්න.', '⛅'),
      ('වෙළඳපල යාවත්කාලීන',   'අදට තක්කාලි මිල 12%කින් ඉහළ ගොස් ඇත.',                          '📈'),
      ('බෝග ඉඟිය',              'වියළි කාලවලදී පස් ආර්ද්‍රතාවය රඳවා ගැනීමට ගොඩ යොදන්න.',          '🌿'),
      ('පළිබෝධ අනතුරු ඇඟවීම', 'ඔබේ ප්‍රදේශයේ ගෑනා ක්‍රියාකාරිත්වය හඳුනාගෙන ඇත. බෝග පරීක්ෂා කරන්න.', '🐛'),
    ];

    final items = isSinhala ? itemsSi : itemsEn;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l10n.notifications,
            style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final n = items[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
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
                      color: Color.fromRGBO(149, 183, 136, 0.12), shape: BoxShape.circle),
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
                      const SizedBox(height: 4),
                      Text(n.$2,
                          style: TextStyle(
                              color: AppColors.text.withOpacity(0.75), height: 1.35)),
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
