import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFFF8FAF7);
  static const primary = Color(0xFF439411);
  static const text = Color(0xFF599992);
  static const accent = Color(0xFF95B788);

  static const danger = Color(0xFFEF4444);
  static const warning = Color(0xFFEAB308);
  static const info = Color(0xFF3B82F6);
  static const purple = Color(0xFF8B5CF6);
  static const primaryDark = Color(0xFF367A0D);
}

class AppRadii {
  static const r16 = BorderRadius.all(Radius.circular(16));
  static const r20 = BorderRadius.all(Radius.circular(20));
  static const r24 = BorderRadius.all(Radius.circular(24));
  static const r30 = BorderRadius.all(Radius.circular(30));
  static const r32 = BorderRadius.all(Radius.circular(32));
}

class AppShadows {
  static List<BoxShadow> soft = const [
    BoxShadow(
      color: Color.fromRGBO(89, 153, 146, 0.08),
      blurRadius: 15,
      offset: Offset(0, 4),
    )
  ];

  static List<BoxShadow> topSoft = const [
    BoxShadow(
      color: Color.fromRGBO(89, 153, 146, 0.10),
      blurRadius: 10,
      offset: Offset(0, -4),
    )
  ];
}
