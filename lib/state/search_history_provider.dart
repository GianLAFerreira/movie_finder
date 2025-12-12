import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SearchHistoryProvider extends ChangeNotifier {
  static const _key = 'searchHistory';
  final int maxItems;
  List<String> _items = [];

  List<String> get items => List.unmodifiable(_items);

  SearchHistoryProvider({this.maxItems = 20});

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      final list = (jsonDecode(raw) as List<dynamic>).cast<String>();
      _items = list;
    } else {
      _items = [];
    }
    notifyListeners();
  }

  Future<void> add(String term) async {
    final t = term.trim();
    if (t.isEmpty) return;
    // remove duplicado e coloca no topo
    _items.removeWhere((e) => e.toLowerCase() == t.toLowerCase());
    _items.insert(0, t);
    // limita tamanho
    if (_items.length > maxItems) {
      _items = _items.sublist(0, maxItems);
    }
    await _persist();
    notifyListeners();
  }

  Future<void> removeAt(int index) async {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    await _persist();
    notifyListeners();
  }

  Future<void> clear() async {
    _items.clear();
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_items));
  }
}