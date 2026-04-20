class UserProfile {
  String name;
  String phone;
  String location;
  String mainCrop;

  UserProfile({
    required this.name,
    required this.phone,
    required this.location,
    required this.mainCrop,
  });

  UserProfile copyWith({
    String? name,
    String? phone,
    String? location,
    String? mainCrop,
  }) {
    return UserProfile(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      mainCrop: mainCrop ?? this.mainCrop,
    );
  }
}

class Vegetable {
  final String name;
  final int price;
  final int stockPercent;
  final String stockStatus;
  final String emoji;

  const Vegetable({
    required this.name,
    required this.price,
    required this.stockPercent,
    required this.stockStatus,
    required this.emoji,
  });
}

class CartItem {
  final int id;
  final String name;
  final int price;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,
  });
}
