import 'package:flutter/material.dart';

import '../  assets/langs/en.dart';
import '../  assets/langs/fr.dart';

class LocalizationService extends ChangeNotifier {
  // Default language
  Map<String, String> _currentLang = en; // English by default

  Map<String, String> get currentLang => _currentLang;

  // Switch language: 'en' or 'fr'
  void changeLanguage(String langCode) {
    if (langCode == 'en') {
      _currentLang = en;
    } else if (langCode == 'fr') {
      _currentLang = fr;
    }
    notifyListeners(); // Update UI
  }

  // Get text by key
  String text(String key) {
    return _currentLang[key] ?? key;
  }
}
