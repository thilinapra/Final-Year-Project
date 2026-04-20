import 'package:flutter/material.dart';
import '../theme.dart';

class TopNav extends StatelessWidget {
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;
  final bool showSearch;
  final String? title;
  final String subtitle;

  const TopNav({
    super.key,
    required this.onNotificationTap,
    required this.onProfileTap,
    this.showSearch = true,
    this.title,
    this.subtitle = 'Farm Smarter, Grow Better',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(89, 153, 146, 0.05),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title ?? 'Hello, User!',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  _IconButton(
                    icon: Icons.notifications_none_rounded,
                    showDot: true,
                    onTap: onNotificationTap,
                  ),
                  const SizedBox(width: 12),
                  _IconButton(
                    icon: Icons.person_outline_rounded,
                    onTap: onProfileTap,
                  ),
                ],
              ),
            ],
          ),
          if (showSearch) ...[
            const SizedBox(height: 14),
            _SearchField(),
          ],
        ],
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool showDot;

  const _IconButton({
    required this.icon,
    required this.onTap,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.bg,
              shape: BoxShape.circle,
              border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.2)),
            ),
            child: Icon(icon, size: 20, color: AppColors.text),
          ),
          if (showDot)
            Positioned(
              right: 10,
              top: 10,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(149, 183, 136, 0.2),
        borderRadius: BorderRadius.circular(999),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, size: 18, color: AppColors.text),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search crops, weather, prices...',
                hintStyle: TextStyle(color: AppColors.text.withOpacity(0.6)),
                border: InputBorder.none,
              ),
              style: const TextStyle(color: AppColors.text),
            ),
          ),
        ],
      ),
    );
  }
}
