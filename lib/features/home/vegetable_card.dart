import 'package:flutter/material.dart';
import '../../core/theme.dart';

class VegetableCard extends StatelessWidget {
  final String name;
  final int price;
  final int stockPercent;
  final String stockStatus;
  final String emoji;
  final VoidCallback? onTap;

  const VegetableCard({
    super.key,
    required this.name,
    required this.price,
    required this.stockPercent,
    required this.stockStatus,
    required this.emoji,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: AppShadows.soft,
          border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.10)),
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(149, 183, 136, 0.10),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(emoji, style: const TextStyle(fontSize: 28)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.text)),
                      ),
                      Text('Rs $price/kg', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: stockPercent / 100.0,
                      minHeight: 8,
                      backgroundColor: const Color.fromRGBO(149, 183, 136, 0.30),
                      valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text('$stockPercent% Stock', style: TextStyle(fontSize: 12, color: AppColors.text.withOpacity(0.8))),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(67, 148, 17, 0.10),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(stockStatus, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary)),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
