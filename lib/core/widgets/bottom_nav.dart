import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../theme.dart';

enum AppTab { marketplace, news, home, chat, settings }

class BottomNav extends StatelessWidget {
  final AppTab activeTab;
  final ValueChanged<AppTab> onTabChange;

  const BottomNav({super.key, required this.activeTab, required this.onTabChange});

  Color _color(AppTab tab) =>
      activeTab == tab ? AppColors.primary : AppColors.text.withOpacity(0.45);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: const Color.fromRGBO(149, 183, 136, 0.3))),
      ),
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.storefront_outlined,
              label: l10n.market,
              color: _color(AppTab.marketplace),
              onTap: () => onTabChange(AppTab.marketplace),
            ),
            _NavItem(
              icon: Icons.newspaper_outlined,
              label: l10n.news,
              color: _color(AppTab.news),
              onTap: () => onTabChange(AppTab.news),
            ),
            _HomeItem(
              label: l10n.home,
              active: activeTab == AppTab.home,
              onTap: () => onTabChange(AppTab.home),
            ),
            _NavItem(
              icon: Icons.chat_bubble_outline_rounded,
              label: l10n.chat,
              color: _color(AppTab.chat),
              onTap: () => onTabChange(AppTab.chat),
            ),
            _NavItem(
              icon: Icons.settings_outlined,
              label: l10n.settings,
              color: _color(AppTab.settings),
              onTap: () => onTabChange(AppTab.settings),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _NavItem(
      {required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 22, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: color),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeItem extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _HomeItem({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textColor = active ? AppColors.primary : AppColors.text.withOpacity(0.45);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        width: 56,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.translate(
              offset: const Offset(0, -12),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: AppShadows.topSoft,
                ),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.home_rounded, size: 22, color: Colors.white),
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -12),
              child: Text(
                label,
                style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: textColor),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
