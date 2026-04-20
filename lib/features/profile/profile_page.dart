import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../auth/start_page.dart';
import '../profile/edit_profile_page.dart';
import '../profile/my_crops_page.dart';

class ProfilePage extends StatelessWidget {
  static const route = '/profile';
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profile = context.watch<AppState>().profile;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l10n.profile, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pushNamed(EditProfilePage.route),
            child: Text(l10n.edit,
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color.fromRGBO(149, 183, 136, 0.18),
                    child: Icon(Icons.person_rounded, color: AppColors.primary, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.w900, color: AppColors.text, fontSize: 18)),
                        const SizedBox(height: 6),
                        Text(profile.phone,
                            style: TextStyle(color: AppColors.text.withOpacity(0.75))),
                        const SizedBox(height: 4),
                        Text(profile.location,
                            style: TextStyle(color: AppColors.text.withOpacity(0.75))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _Tile(
              icon: Icons.grass_rounded,
              title: l10n.mainCrop,
              subtitle: profile.mainCrop,
              onTap: () {},
            ),
            _Tile(
              icon: Icons.spa_rounded,
              title: l10n.crops,
              subtitle: l10n.seeAll,
              onTap: () => Navigator.of(context).pushNamed(MyCropsPage.route),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () =>
                    Navigator.of(context).pushNamedAndRemoveUntil(StartPage.route, (r) => false),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  side: const BorderSide(color: AppColors.danger),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: Text(l10n.logout, style: const TextStyle(fontWeight: FontWeight.w900)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _Tile({required this.icon, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
      ),
      child: ListTile(
        leading: Container(
          width: 42, height: 42,
          decoration: const BoxDecoration(color: Color.fromRGBO(149, 183, 136, 0.12), shape: BoxShape.circle),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
        subtitle: Text(subtitle, style: TextStyle(color: AppColors.text.withOpacity(0.7))),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.text),
        onTap: onTap,
      ),
    );
  }
}
