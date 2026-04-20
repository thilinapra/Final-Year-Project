import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/app_state.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';
import 'models.dart';

class VegetableDetailPage extends StatelessWidget {
  static const route = '/vegetable-detail';
  final VegetableVM? vegetable;

  const VegetableDetailPage({super.key, required this.vegetable});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;
    final veg = vegetable ??
        const VegetableVM(
          name: 'Vegetable',
          nameSi: 'එළවළු',
          price: 0,
          stockPercent: 0,
          stockStatus: 'N/A',
          stockStatusSi: 'N/A',
          emoji: '🥬',
        );
    final displayName = isSinhala ? veg.nameSi : veg.name;
    final displayStatus = isSinhala ? veg.stockStatusSi : veg.stockStatus;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: 260,
                color: const Color.fromRGBO(149, 183, 136, 0.10),
                child: Stack(
                  children: [
                    SafeArea(
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Text(veg.emoji, style: const TextStyle(fontSize: 86, shadows: [Shadow(blurRadius: 30, color: Colors.black12)])),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  transform: Matrix4.translationValues(0, -20, 0),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                    boxShadow: [
                      BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.05), blurRadius: 40, offset: Offset(0, -10)),
                    ],
                  ),
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 110),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(displayName, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.text)),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('₹${veg.price}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.primary)),
                                Text('per kg', style: TextStyle(fontSize: 12, color: AppColors.text.withOpacity(0.6))),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded, size: 16, color: Color(0xFFEAB308)),
                            const SizedBox(width: 6),
                            const Text('4.8', style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                            const SizedBox(width: 8),
                            Text('(120 reviews)', style: TextStyle(color: AppColors.text.withOpacity(0.6))),
                          ],
                        ),
                        const SizedBox(height: 22),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Stock Availability', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                            Text('${veg.stockPercent}%', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: veg.stockPercent / 100.0,
                            minHeight: 10,
                            backgroundColor: const Color.fromRGBO(149, 183, 136, 0.30),
                            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: const Color.fromRGBO(67, 148, 17, 0.10), borderRadius: BorderRadius.circular(999)),
                          child: Text(displayStatus, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.primary)),
                        ),
                        const SizedBox(height: 22),
                        Row(
                          children: const [
                            Expanded(child: _InfoCard(icon: Icons.access_time_rounded, title: 'Delivery Time', value: '24 Hours')),
                            SizedBox(width: 12),
                            Expanded(child: _InfoCard(icon: Icons.local_shipping_outlined, title: 'Delivery Charge', value: 'Free')),
                          ],
                        ),
                        const SizedBox(height: 26),
                        const Text('Description', style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                        const SizedBox(height: 8),
                        Text(
                         'Fresh, organic $displayName harvested directly from local farms. Grown without harmful pesticides and perfect for your daily cooking needs. Quality checked and guaranteed fresh upon delivery.',
                          style: TextStyle(color: AppColors.text.withOpacity(0.85), height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              top: false,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: const Color.fromRGBO(149, 183, 136, 0.20))),
                ),
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                     onPressed: () {
                      context.read<AppState>().addToCart(name: veg.name, price: veg.price);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.addedToCart)),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: const StadiumBorder(),
                    ),
                    icon: const Icon(Icons.shopping_cart_outlined, size: 20),
                    label: Text(l10n.addToCart, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoCard({required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(height: 10),
          Text(title, style: TextStyle(fontSize: 12, color: AppColors.text.withOpacity(0.6))),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
        ],
      ),
    );
  }
}
