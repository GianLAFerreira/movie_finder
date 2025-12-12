// lib/state/settings_provider.dart
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  bool darkMode = false;
  String lastSearch = '';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    darkMode = prefs.getBool('darkMode') ?? false;
    lastSearch = prefs.getString('lastSearch') ?? '';
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    darkMode = value;
    await prefs.setBool('darkMode', value);
    notifyListeners();
  }

  Future<void> saveLastSearch(String q) async {
    final prefs = await SharedPreferences.getInstance();
    lastSearch = q;
    await prefs.setString('lastSearch', q);
    notifyListeners();
  }
}