import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/app_state.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets/top_nav.dart';
import '../notifications/notifications_page.dart';
import '../profile/profile_page.dart';
import '../crops/crops_page.dart';
import '../weather/weather_page.dart';
import '../price/price_page.dart';
import '../decisions/decisions_page.dart';
import 'chatbot_fab.dart';
import 'models.dart';
import 'vegetable_card.dart';
import 'vegetable_detail_page.dart';
import 'quick_actions.dart';

class HomePage extends StatelessWidget {
  final void Function(String message) onShowToast;
  final VoidCallback onGoToChat;
  const HomePage({super.key, required this.onShowToast, required this.onGoToChat});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;
    final userName = context.watch<AppState>().profile.name;
    final firstName = userName.trim().isEmpty ? 'User' : userName.split(' ').first;

    const vegetables = [
      VegetableVM(name: 'Brinjals',    nameSi: 'වම්බටු',      price: 120, stockPercent: 25, stockStatus: 'LOW STOCK',  stockStatusSi: 'අඩු තොගය',    emoji: '🍆'),
      VegetableVM(name: 'Carrots',     nameSi: 'කැරට්',       price: 85,  stockPercent: 55, stockStatus: 'MID STOCK',  stockStatusSi: 'මධ්‍යම තොගය', emoji: '🥕'),
      VegetableVM(name: 'Green Beans', nameSi: 'බෝංචි',       price: 95,  stockPercent: 40, stockStatus: 'HALF SOLD',  stockStatusSi: 'අඩක් විකිණී',  emoji: '🥬'),
      VegetableVM(name: 'Tomatoes',    nameSi: 'තක්කාලි',     price: 60,  stockPercent: 70, stockStatus: 'MID STOCK',  stockStatusSi: 'මධ්‍යම තොගය', emoji: '🍅'),
      VegetableVM(name: 'Cabbage',     nameSi: 'ගෝවා',        price: 45,  stockPercent: 15, stockStatus: 'LOW STOCK',  stockStatusSi: 'අඩු තොගය',    emoji: '🥬'),
      VegetableVM(name: 'Pumpkin',     nameSi: 'වට්ටක්කා',    price: 35,  stockPercent: 80, stockStatus: 'IN STOCK',   stockStatusSi: 'තොගයේ ඇත',    emoji: '🎃'),
      VegetableVM(name: 'Okra',        nameSi: 'බණ්ඩක්කා',    price: 110, stockPercent: 30, stockStatus: 'LOW STOCK',  stockStatusSi: 'අඩු තොගය',    emoji: '🌿'),
      VegetableVM(name: 'Chili',       nameSi: 'මිරිස්',      price: 150, stockPercent: 20, stockStatus: 'LIMITED',    stockStatusSi: 'සීමිත ප්‍රමාණය',emoji: '🌶️'),
      VegetableVM(name: 'Onion',       nameSi: 'ළූණු',        price: 75,  stockPercent: 50, stockStatus: 'HALF SOLD',  stockStatusSi: 'අඩක් විකිණී',  emoji: '🧅'),
    ];

    void navigate(String page) {
      switch (page) {
        case 'crops':
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CropsPage()));
          break;
        case 'weather':
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WeatherPage()));
          break;
        case 'price':
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PricePage()));
          break;
        case 'decisions':
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DecisionsPage()));
          break;
      }
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(bottom: 120),
            children: [
              TopNav(
                onNotificationTap: () => Navigator.of(context).pushNamed(NotificationsPage.route),
                onProfileTap: () => Navigator.of(context).pushNamed(ProfilePage.route),
                title: '${l10n.helloUser}, $firstName!',
                subtitle: l10n.appTagline,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    QuickActions(onNavigate: navigate),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(l10n.freshVegetables,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.text)),
                          TextButton(
                            onPressed: () {},
                            child: Text(l10n.seeAll,
                                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    for (final v in vegetables)
                      VegetableCard(
                        name: isSinhala ? v.nameSi : v.name,
                        price: v.price,
                        stockPercent: v.stockPercent,
                        stockStatus: isSinhala ? v.stockStatusSi : v.stockStatus,
                        emoji: v.emoji,
                        onTap: () => Navigator.of(context).pushNamed(VegetableDetailPage.route, arguments: v),
                      ),
                  ],
                ),
              ),
            ],
          ),
          ChatBotFab(onTap: onGoToChat),
        ],
      ),
    );
  }
}
