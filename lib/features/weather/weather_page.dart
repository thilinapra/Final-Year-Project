import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    final forecastEn = const [
      ('Today',     'Sunny',   '32° / 24°', '☀️'),
      ('Tomorrow',  'Cloudy',  '29° / 23°', '⛅'),
      ('Thursday',  'Rain',    '27° / 22°', '🌧️'),
      ('Friday',    'Sunny',   '31° / 24°', '☀️'),
    ];

    final forecastSi = const [
      ('අදට',       'අව්ව',         '32° / 24°', '☀️'),
      ('හෙට',       'වලාකුළු',      '29° / 23°', '⛅'),
      ('බ්‍රහස්',   'වැසි',         '27° / 22°', '🌧️'),
      ('සිකු',      'අව්ව',         '31° / 24°', '☀️'),
    ];

    final forecast = isSinhala ? forecastSi : forecastEn;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l10n.weather, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                boxShadow: const [
                  BoxShadow(
                      color: Color.fromRGBO(89, 153, 146, 0.08),
                      blurRadius: 24,
                      offset: Offset(0, 10))
                ],
                border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70, height: 70,
                    decoration: const BoxDecoration(
                        color: Color.fromRGBO(149, 183, 136, 0.10), shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: const Text('☀️', style: TextStyle(fontSize: 34)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isSinhala ? 'කොළඹ, ශ්‍රී ලංකාව' : 'Colombo, Sri Lanka',
                          style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          isSinhala
                              ? 'අව්ව • ආර්ද්‍රතාවය 48% • සුළඟ 12km/h'
                              : 'Sunny • Humidity 48% • Wind 12km/h',
                          style: TextStyle(color: AppColors.text.withOpacity(0.7)),
                        ),
                      ],
                    ),
                  ),
                  const Text('32°',
                      style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: AppColors.primary)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.builder(
                itemCount: forecast.length,
                itemBuilder: (context, i) {
                  final f = forecast[i];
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
                        Text(f.$4, style: const TextStyle(fontSize: 22)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(f.$1,
                                style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text))),
                        Text(f.$2, style: TextStyle(color: AppColors.text.withOpacity(0.7))),
                        const SizedBox(width: 12),
                        Text(f.$3,
                            style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary)),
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
