import 'package:flutter/material.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool get isSinhala => _locale.languageCode == 'si';

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }

  void toggleLocale() {
    _locale = isSinhala ? const Locale('en') : const Locale('si');
    print('Locale changed to: ${_locale.languageCode}');
    notifyListeners();
  }
}
