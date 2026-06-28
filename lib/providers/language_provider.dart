import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/constents.dart';

class LanguageProvider with ChangeNotifier {
  Locale _locale = Locale(Constants.box.read("selectedLanguage") == null
      ? 'en'
      : '${Constants.box.read("selectedLanguage")}');

  Locale get locale => _locale;

  void setLocale(String languageCode) {
    _locale = Locale(languageCode);

    notifyListeners();
  }
}
