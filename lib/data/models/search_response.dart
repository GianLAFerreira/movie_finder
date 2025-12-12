import 'movie_search_item.dart';

class SearchResponse {
  final List<MovieSearchItem> search;
  final String? totalResults;
  final bool response;
  final String? error;

  SearchResponse({
    required this.search,
    required this.totalResults,
    required this.response,
    required this.error,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    final resp = (json['Response'] ?? 'False').toString().toLowerCase() == 'true';
    return SearchResponse(
      search: (json['Search'] as List<dynamic>?)
          ?.map((e) => MovieSearchItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      totalResults: json['totalResults'] as String?,
      response: resp,
      error: json['Error'] as String?,
    );
  }
}