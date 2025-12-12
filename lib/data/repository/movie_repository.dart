import '../api/omdb_api.dart';
import '../db/favorites_db.dart';
import '../models/movie_detail.dart';
import '../models/search_response.dart';

class MovieRepository {
  final OmdbApi _api;
  final FavoritesDb _db;

  MovieRepository({OmdbApi? api, FavoritesDb? db})
      : _api = api ?? OmdbApi(),
        _db = db ?? FavoritesDb.instance;

  Future<SearchResponse> search(String query, {int page = 1}) {
    return _api.searchMovies(query, page: page);
  }

  Future<MovieDetail> detail(String imdbId) {
    return _api.getMovieDetail(imdbId);
  }

  Future<void> saveFavorite(MovieDetail d) async {
    await _db.upsert(
      imdbId: d.imdbID,
      title: d.title,
      year: d.year,
      posterUrl: d.poster,
      plot: d.plot,
      imdbRating: d.imdbRating,
    );
  }

  Future<void> removeFavorite(String imdbId) => _db.deleteById(imdbId);

  Future<List<Map<String, dynamic>>> getFavorites() => _db.getAll();

  Future<bool> isFavorite(String imdbId) async {
    final row = await _db.getById(imdbId);
    return row != null;
  }
}