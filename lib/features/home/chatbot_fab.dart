import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class ChatBotFab extends StatelessWidget {
  final VoidCallback onTap;
  const ChatBotFab({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isSinhala = context.watch<LocaleProvider>().isSinhala;
    return Positioned(
      right: 18,
      bottom: 24,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(999),
            boxShadow: const [
              BoxShadow(
                  color: Color.fromRGBO(67, 148, 17, 0.30),
                  blurRadius: 24,
                  offset: Offset(0, 12)),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.smart_toy_outlined, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                isSinhala ? 'AI අසන්න' : 'Ask AI',
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
