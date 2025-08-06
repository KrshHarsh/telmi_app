import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageChangeController with ChangeNotifier {
  Locale? _appLocale;
  Locale? get appLocale => _appLocale;

  Future<void> languageChange(Locale type) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    _appLocale = type;
    if (type == const Locale("en")) {
      await sp.setString("language_code", "en");
    } else if (type == const Locale('ru')) {
      await sp.setString("language_code", "ru");
    } else if (type == const Locale("it")) {
      await sp.setString("language_code", "it");
    } else if (type == const Locale("hi")) {
      await sp.setString("language_code", "hi");
    } else if (type == const Locale("es")) {
      await sp.setString("language_code", "es");
    } else if (type == const Locale("fr")) {
      await sp.setString("language_code", "fr");
    } else if (type == const Locale("de")) {
      await sp.setString("language_code", "de");
    } else if (type == const Locale("zh")) {
      await sp.setString("language_code", "zh");
    }
    notifyListeners();
  }
}
