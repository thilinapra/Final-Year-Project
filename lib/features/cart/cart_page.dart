import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_state.dart';
import '../../core/theme.dart';

class CartPage extends StatelessWidget {
  static const route = '/cart';
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final total = app.cart.fold<int>(0, (sum, it) => sum + it.price * it.quantity);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Cart', style: TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: app.cart.isEmpty
          ? Center(
              child: Text('Your cart is empty', style: TextStyle(color: AppColors.text.withOpacity(0.7), fontWeight: FontWeight.w700)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: app.cart.length,
                    itemBuilder: (context, i) {
                      final item = app.cart[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                                  const SizedBox(height: 4),
                                  Text('Rs ${item.price}', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary)),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                _QtyButton(
                                  icon: Icons.remove_rounded,
                                  onTap: () => context.read<AppState>().updateQuantity(item.id, -1),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                                ),
                                _QtyButton(
                                  icon: Icons.add_rounded,
                                  onTap: () => context.read<AppState>().updateQuantity(item.id, 1),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                            IconButton(
                              onPressed: () => context.read<AppState>().removeFromCart(item.id),
                              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.danger),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(top: BorderSide(color: const Color.fromRGBO(149, 183, 136, 0.2))),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Total', style: TextStyle(color: AppColors.text.withOpacity(0.7))),
                              const SizedBox(height: 4),
                              Text('Rs $total', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.primary)),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: const StadiumBorder(),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                          ),
                          child: const Text('Checkout', style: TextStyle(fontWeight: FontWeight.w900)),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(149, 183, 136, 0.16),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: AppColors.text),
      ),
    );
  }
}
