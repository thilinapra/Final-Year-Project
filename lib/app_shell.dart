import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_state.dart';
import 'core/widgets/bottom_nav.dart';
import 'core/widgets/toast_banner.dart';
import 'features/home/home_page.dart';
import 'features/marketplace/marketplace_page.dart';
import 'features/news/news_page.dart';
import 'features/chat/chat_page.dart';
import 'features/settings/settings_page.dart';

class AppShell extends StatefulWidget {
  static const route = '/shell';
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  AppTab _tab = AppTab.home;
  bool _toastVisible = false;
  String _toastMessage = '';

  void _showToast(String msg) {
    setState(() {
      _toastMessage = msg;
      _toastVisible = true;
    });
  }

  /// Called by the "Ask AI" button on the home page — switches to Chat tab
  void _goToChat() {
    setState(() => _tab = AppTab.chat);
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();

    Widget body;
    switch (_tab) {
      case AppTab.marketplace:
        body = MarketplacePage(
          onAddToCartToast: () => _showToast('Added to Cart Successfully!'),
        );
        break;
      case AppTab.news:
        body = const NewsPage();
        break;
      case AppTab.chat:
        body = const ChatPage();
        break;
      case AppTab.settings:
        body = const SettingsPage();
        break;
      case AppTab.home:
      default:
        body = HomePage(
          onShowToast: _showToast,
          onGoToChat: _goToChat,
        );
    }

    return Scaffold(
      // Using bottomNavigationBar ensures the body never overlaps the nav
      bottomNavigationBar: BottomNav(
        activeTab: _tab,
        onTabChange: (t) => setState(() => _tab = t),
      ),
      body: Stack(
        children: [
          body,
          ToastBanner(
            message: _toastMessage,
            isVisible: _toastVisible,
            onClose: () => setState(() => _toastVisible = false),
          ),
          // Invisible widget to consume cartCount for state
          Positioned(
            left: -1000, top: -1000,
            child: Text('${app.cartCount}'),
          ),
        ],
      ),
    );
  }
}
