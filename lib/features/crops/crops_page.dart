import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class CropsPage extends StatefulWidget {
  const CropsPage({super.key});

  @override
  State<CropsPage> createState() => _CropsPageState();
}

class _CropsPageState extends State<CropsPage> {
  String search = '';
  int categoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    final categoriesEn = ['All', 'Vegetables', 'Fruits', 'Grains', 'Pulses', 'Commercial'];
    final categoriesSi = ['සියල්ල', 'එළවළු', 'පළතුරු', 'ධාන්‍ය', 'රනිල', 'ව්‍යාපාරික'];
    final categories = isSinhala ? categoriesSi : categoriesEn;
    final selectedCatEn = categoriesEn[categoryIndex];

    final cropsEn = const [
      ('Rice',      'Grains',      'Kharif',   '120-150 days', 'High',   '🍚'),
      ('Wheat',     'Grains',      'Rabi',     '100-120 days', 'Medium', '🌾'),
      ('Tomatoes',  'Vegetables',  'All Year', '60-80 days',   'Medium', '🍅'),
      ('Potatoes',  'Vegetables',  'Rabi',     '90-110 days',  'Medium', '🥔'),
      ('Corn',      'Grains',      'Kharif',   '90-110 days',  'Medium', '🌽'),
      ('Sugarcane', 'Commercial',  'Annual',   '300-360 days', 'High',   '🎋'),
      ('Cotton',    'Commercial',  'Kharif',   '150-180 days', 'Medium', '☁️'),
      ('Soybeans',  'Pulses',      'Kharif',   '90-100 days',  'Low',    '🌱'),
    ];

    final cropsSi = const [
      ('වී',           'ධාන්‍ය',       'කාරීෆ්',      'දින 120-150', 'ඉහළ',    '🍚'),
      ('තිරිඟු',       'ධාන්‍ය',       'රාබී',        'දින 100-120', 'මධ්‍යම', '🌾'),
      ('තක්කාලි',     'එළවළු',        'වසර පුරා',   'දින 60-80',   'මධ්‍යම', '🍅'),
      ('ආලු',          'එළවළු',        'රාබී',        'දින 90-110',  'මධ්‍යම', '🥔'),
      ('ඉරිඟු',        'ධාන්‍ය',       'කාරීෆ්',      'දින 90-110',  'මධ්‍යම', '🌽'),
      ('උක්',          'ව්‍යාපාරික',   'වාර්ෂික',     'දින 300-360', 'ඉහළ',    '🎋'),
      ('කපු',          'ව්‍යාපාරික',   'කාරීෆ්',      'දින 150-180', 'මධ්‍යම', '☁️'),
      ('සෝයා',         'රනිල',         'කාරීෆ්',      'දින 90-100',  'අඩු',    '🌱'),
    ];

    final crops = isSinhala ? cropsSi : cropsEn;

    final filtered = List.generate(crops.length, (i) {
      final si = crops[i];
      final en = cropsEn[i];
      final okCat = selectedCatEn == 'All' || en.$2 == selectedCatEn;
      final okSearch = si.$1.toLowerCase().contains(search.toLowerCase()) ||
          en.$1.toLowerCase().contains(search.toLowerCase());
      return okCat && okSearch ? si : null;
    }).whereType<(String, String, String, String, String, String)>().toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
                      ),
                      Expanded(
                        child: Text(l10n.crops,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.text)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(149, 183, 136, 0.20),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded, color: AppColors.text.withOpacity(0.6)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            onChanged: (v) => setState(() => search = v),
                            decoration: InputDecoration(
                              hintText: isSinhala ? 'බෝග සොයන්න...' : 'Search crops...',
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, i) {
                        final active = i == categoryIndex;
                        return ChoiceChip(
                          label: Text(categories[i]),
                          selected: active,
                          onSelected: (_) => setState(() => categoryIndex = i),
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                              color: active ? Colors.white : AppColors.text,
                              fontWeight: FontWeight.w700),
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: Color.fromRGBO(149, 183, 136, 0.20)),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filtered.length,
                itemBuilder: (context, i) {
                  final c = filtered[i];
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
                      children: [
                        Container(
                          width: 56, height: 56,
                          decoration: const BoxDecoration(
                              color: Color.fromRGBO(149, 183, 136, 0.10), shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Text(c.$6, style: const TextStyle(fontSize: 26)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(c.$1,
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.text)),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 10, runSpacing: 6,
                                children: [
                                  _Meta(icon: Icons.water_drop_outlined,
                                      text: '${isSinhala ? 'ජලය' : 'Water'}: ${c.$5}'),
                                  _Meta(icon: Icons.calendar_month_outlined, text: c.$4),
                                  _Meta(icon: Icons.wb_sunny_outlined, text: c.$3),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Meta({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 12, color: AppColors.text.withOpacity(0.75))),
      ],
    );
  }
}
