/// Manages the selected app launguage
///
/// Stores the current language and notfies MatrialApp
/// when user switches between supported languages.

import 'package:flutter/material.dart';

class LocalizationProvider extends ChangeNotifier {
  Locale _locale = const Locale('en'); // default to english

  // get current locale
  Locale get locale {
    return _locale;
  }

  /// Changes the app locale.
  void setLocale(Locale locale) {
    if (_locale == locale) {
      return;
    }

    _locale = locale;
    notifyListeners();
  }

  void setEnglish() {
    setLocale(const Locale('en'));
  }

  void setSpanish() {
    setLocale(const Locale('es'));
  }
}
