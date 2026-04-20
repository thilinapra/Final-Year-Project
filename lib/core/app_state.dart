import 'package:flutter/foundation.dart';
import '../core/models.dart';

class AppState extends ChangeNotifier {
  UserProfile profile = UserProfile(
    name: 'John Doe',
    phone: '+91 98765 43210',
    location: 'Pune, Maharashtra',
    mainCrop: 'Organic Vegetables',
  );

  final List<CartItem> cart = [];

  int get cartCount => cart.fold<int>(0, (acc, item) => acc + item.quantity);

  void addToCart({required String name, required int price, int? id}) {
    final existing = cart.where((c) => c.name == name || (id != null && c.id == id)).toList();
    if (existing.isNotEmpty) {
      existing.first.quantity += 1;
    } else {
      cart.add(CartItem(id: id ?? DateTime.now().millisecondsSinceEpoch, name: name, price: price, quantity: 1));
    }
    notifyListeners();
  }

  void updateQuantity(int id, int delta) {
    for (final item in cart) {
      if (item.id == id) {
        item.quantity = (item.quantity + delta).clamp(1, 9999);
        break;
      }
    }
    notifyListeners();
  }

  void removeFromCart(int id) {
    cart.removeWhere((i) => i.id == id);
    notifyListeners();
  }

  void updateProfile(UserProfile updated) {
    profile = updated;
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    notifyListeners();
  }
}
