class MovieDetail {
  final String title;
  final String year;
  final String rated;
  final String released;
  final String runtime;
  final String genre;
  final String director;
  final String writer;
  final String actors;
  final String plot;
  final String language;
  final String poster;
  final String imdbRating;
  final String imdbID;
  final bool response;
  final String? error;

  MovieDetail({
    required this.title,
    required this.year,
    required this.rated,
    required this.released,
    required this.runtime,
    required this.genre,
    required this.director,
    required this.writer,
    required this.actors,
    required this.plot,
    required this.language,
    required this.poster,
    required this.imdbRating,
    required this.imdbID,
    required this.response,
    this.error,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    final resp = (json['Response'] ?? 'False').toString().toLowerCase() == 'true';
    return MovieDetail(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      rated: json['Rated'] ?? '',
      released: json['Released'] ?? '',
      runtime: json['Runtime'] ?? '',
      genre: json['Genre'] ?? '',
      director: json['Director'] ?? '',
      writer: json['Writer'] ?? '',
      actors: json['Actors'] ?? '',
      plot: json['Plot'] ?? '',
      language: json['Language'] ?? '',
      poster: json['Poster'] ?? '',
      imdbRating: json['imdbRating'] ?? '',
      imdbID: json['imdbID'] ?? '',
      response: resp,
      error: json['Error'],
    );
  }
}