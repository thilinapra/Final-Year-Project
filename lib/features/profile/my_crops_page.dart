import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';

class MyCropsPage extends StatelessWidget {
  static const route = '/my-crops';
  const MyCropsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Crop data: (nameKey, plantedDate, stageKey, emoji)
    final crops = [
      (l10n.tomatoes, 'Jan 10', 'flowering', '🍅'),
      (l10n.wheat, 'Dec 05', 'vegetative', '🌾'),
      (l10n.onion, 'Jan 22', 'seedling', '🧅'),
    ];

    String stageLabel(String key) {
      switch (key) {
        case 'flowering':
          return l10n.stageFlowering;
        case 'vegetative':
          return l10n.stageVegetative;
        case 'seedling':
        default:
          return l10n.stageSeedling;
      }
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l10n.myCrops, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: crops.length,
        itemBuilder: (context, i) {
          final c = crops[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(149, 183, 136, 0.10),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(c.$4, style: const TextStyle(fontSize: 24)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.$1,
                          style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                      const SizedBox(height: 6),
                      Text(
                        '${l10n.planted}: ${c.$2}  •  ${stageLabel(c.$3)}',
                        style: TextStyle(color: AppColors.text.withOpacity(0.75)),
                      ),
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
