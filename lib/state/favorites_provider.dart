import 'package:flutter/foundation.dart';
import '../data/repository/movie_repository.dart';

class FavoriteItem {
  final String imdbId;
  final String title;
  final String year;
  final String posterUrl;

  FavoriteItem(this.imdbId, this.title, this.year, this.posterUrl);
}

class FavoritesProvider extends ChangeNotifier {
  final MovieRepository repo;
  bool loading = false;
  List<FavoriteItem> items = [];

  FavoritesProvider(this.repo);

  Future<void> refresh() async {
    loading = true;
    notifyListeners();
    final rows = await repo.getFavorites();
    items = rows
        .map((e) => FavoriteItem(
      e['imdbId'] as String,
      (e['title'] ?? '') as String,
      (e['year'] ?? '') as String,
      (e['posterUrl'] ?? '') as String,
    ))
        .toList();
    loading = false;
    notifyListeners();
  }
}