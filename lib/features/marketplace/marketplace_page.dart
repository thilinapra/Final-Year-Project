import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/app_state.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets/top_nav.dart';
import '../notifications/notifications_page.dart';
import '../profile/profile_page.dart';
import '../cart/cart_page.dart';

class MarketplacePage extends StatelessWidget {
  final VoidCallback onAddToCartToast;
  const MarketplacePage({super.key, required this.onAddToCartToast});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;
    final app = context.watch<AppState>();

    final items = isSinhala
        ? const [
            ('කාබනික පොහොර',        450,  '1kg ඇසුරුම',    '🧪'),
            ('නිම් ස්ප්‍රේ',         320,  '500ml',           '🌿'),
            ('බීජ ඇසුරුම',          120,  'මිශ්‍ර එළවළු',  '🌱'),
            ('ඩ්‍රිප් කට්ටලය',      2500, 'කුඩා ගොවිපළ',   '💧'),
          ]
        : const [
            ('Organic Fertilizer', 450,  '1kg pack',      '🧪'),
            ('Neem Spray',         320,  '500ml',          '🌿'),
            ('Seeds Pack',         120,  'Mixed veggies',  '🌱'),
            ('Drip Kit',           2500, 'Small farm',     '💧'),
          ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          TopNav(
            onNotificationTap: () => Navigator.of(context).pushNamed(NotificationsPage.route),
            onProfileTap: () => Navigator.of(context).pushNamed(ProfilePage.route),
            title: l10n.marketTitle,
            subtitle: l10n.marketSubtitle,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed(CartPage.route),
                    icon: Stack(
                      children: [
                        const Icon(Icons.shopping_cart_outlined, color: AppColors.primary),
                        if (app.cartCount > 0)
                          Positioned(
                            right: 0, top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                              child: Text('${app.cartCount}',
                                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900)),
                            ),
                          ),
                      ],
                    ),
                    label: Text(l10n.addToCart.split(' ').last,
                        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800)),
                  ),
                ),
                const SizedBox(height: 6),
                for (final it in items)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
                      boxShadow: const [BoxShadow(
                          color: Color.fromRGBO(89, 153, 146, 0.06), blurRadius: 18, offset: Offset(0, 6))],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52, height: 52,
                          decoration: const BoxDecoration(
                              color: Color.fromRGBO(149, 183, 136, 0.10), shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Text(it.$4, style: const TextStyle(fontSize: 24)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(it.$1,
                                  style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                              const SizedBox(height: 4),
                              Text(it.$3, style: TextStyle(color: AppColors.text.withOpacity(0.65))),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Rs ${it.$2}',
                                style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary)),
                            const SizedBox(height: 6),
                            OutlinedButton(
                              onPressed: () {
                                context.read<AppState>().addToCart(name: it.$1, price: it.$2);
                                onAddToCartToast();
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppColors.primary),
                                foregroundColor: AppColors.primary,
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              ),
                              child: Text(isSinhala ? 'එක් කරන්න' : 'Add',
                                  style: const TextStyle(fontWeight: FontWeight.w900)),
                            ),
                          ],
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
