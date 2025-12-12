import 'package:flutter/foundation.dart';
import '../data/models/movie_search_item.dart';
import '../data/models/search_response.dart';
import '../data/repository/movie_repository.dart';

class SearchProvider extends ChangeNotifier {
  final MovieRepository repo;
  bool loading = false;
  String? error;
  List<MovieSearchItem> results = [];
  String lastQuery = '';

  SearchProvider(this.repo);

  Future<void> search(String query) async {
    loading = true;
    error = null;
    lastQuery = query;
    notifyListeners();

    try {
      final SearchResponse res = await repo.search(query);
      if (!res.response) {
        error = res.error ?? 'Nenhum resultado';
        results = [];
      } else {
        results = res.search;
      }
    } catch (e) {
      error = e.toString();
      results = [];
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}