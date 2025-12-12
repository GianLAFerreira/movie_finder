import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/env.dart';
import '../models/search_response.dart';
import '../models/movie_detail.dart';

class OmdbApi {
  final http.Client _client;
  OmdbApi({http.Client? client}) : _client = client ?? http.Client();

  Future<SearchResponse> searchMovies(String query, {int page = 1}) async {
    final uri = Uri.parse('${Env.omdbBaseUrl}?apikey=${Env.omdbApiKey}&s=$query&page=$page');
    final resp = await _client.get(uri);
    final jsonMap = json.decode(resp.body) as Map<String, dynamic>;
    return SearchResponse.fromJson(jsonMap);
  }

  Future<MovieDetail> getMovieDetail(String imdbId) async {
    final uri = Uri.parse('${Env.omdbBaseUrl}?apikey=${Env.omdbApiKey}&i=$imdbId&plot=full');
    final resp = await _client.get(uri);
    final jsonMap = json.decode(resp.body) as Map<String, dynamic>;
    return MovieDetail.fromJson(jsonMap);
  }
}