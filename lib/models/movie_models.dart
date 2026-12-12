class Movie {
  final String title;
  final String overview;
  final String genres;
  final String cast;
  final String director;
  final String runtime;
  bool isFavorite;

  Movie({
    required this.title,
    required this.overview,
    required this.genres,
    required this.cast,
    required this.director,
    required this.runtime,
    this.isFavorite = false,
  });
}

class ChatMessage {
  final String sender;
  final String text;
  final DateTime timestamp;
  final List<Movie> suggestedMovies;

  ChatMessage({
    required this.sender,
    required this.text,
    required this.timestamp,
    this.suggestedMovies = const [],
  });
}

class SearchArchiveItem {
  final String query;
  final DateTime timestamp;

  SearchArchiveItem({required this.query, required this.timestamp});
}
