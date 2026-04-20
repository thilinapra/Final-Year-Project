import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../core/theme.dart';

class QuickActions extends StatelessWidget {
  final void Function(String page) onNavigate;
  const QuickActions({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final actions = [
      _Action(icon: Icons.spa_rounded, label: l10n.crops, page: 'crops'),
      _Action(icon: Icons.cloud_outlined, label: l10n.weather, page: 'weather'),
      _Action(icon: Icons.trending_up_rounded, label: l10n.price, page: 'price'),
      _Action(icon: Icons.lightbulb_outline_rounded, label: l10n.decisions, page: 'decisions'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: actions.map((a) {
          return InkWell(
            onTap: () => onNavigate(a.page),
            borderRadius: BorderRadius.circular(20),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(67, 148, 17, 0.10),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.04),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(a.icon, color: AppColors.primary, size: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  a.label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _Action {
  final IconData icon;
  final String label;
  final String page;
  const _Action({required this.icon, required this.label, required this.page});
}
