import '../models/movie_models.dart';

class MockCsvDatabase {
  static List<Movie> getMoviesDataset() {
    return [
      Movie(title: "Avatar", overview: "In the 22nd century, a paraplegic Marine is dispatched to the moon Pandora...", genres: "Action, Adventure, Fantasy", cast: "Sam Worthington, Zoe Saldana", director: "James Cameron", runtime: "162 min"),
      Movie(title: "Pirates of the Caribbean", overview: "Captain Jack Sparrow encounters various supernatural threats...", genres: "Adventure, Fantasy, Action", cast: "Johnny Depp, Orlando Bloom", director: "Gore Verbinski", runtime: "169 min"),
      Movie(title: "Spectre", overview: "A cryptic message from the past sends James Bond on a rogue mission...", genres: "Action, Adventure, Thriller", cast: "Daniel Craig, Christoph Waltz", director: "Sam Mendes", runtime: "148 min"),
      Movie(title: "The Dark Knight Rises", overview: "Following the death of District Attorney Harvey Dent, Batman assumes responsibility...", genres: "Action, Crime, Drama", cast: "Christian Bale, Michael Caine", director: "Christopher Nolan", runtime: "165 min"),
      Movie(title: "John Carter", overview: "John Carter finds himself mysteriously transported to a war-torn Mars...", genres: "Action, Adventure, Sci-Fi", cast: "Taylor Kitsch, Lynn Collins", director: "Andrew Stanton", runtime: "132 min"),
      Movie(title: "Spider-Man 3", overview: "The seemingly invincible superhero Spider-Man faces a new crop of cosmic threats...", genres: "Fantasy, Action, Adventure", cast: "Tobey Maguire, Kirsten Dunst", director: "Sam Raimi", runtime: "139 min"),
      Movie(title: "Tangled", overview: "When the kingdom's most wanted bandit hides out in a mysterious tower...", genres: "Animation, Comedy, Family", cast: "Zachary Levi, Mandy Moore", director: "Byron Howard", runtime: "100 min"),
      Movie(title: "Avengers: Age of Ultron", overview: "When Tony Stark tries to jumpstart a dormant peacekeeping program...", genres: "Action, Adventure, Sci-Fi", cast: "Robert Downey Jr., Chris Hemsworth", director: "Joss Whedon", runtime: "141 min"),
      Movie(title: "Harry Potter and the Half-Blood Prince", overview: "As Harry Potter begins his sixth year at Hogwarts...", genres: "Adventure, Fantasy, Mystery", cast: "Daniel Radcliffe, Rupert Grint", director: "David Yates", runtime: "153 min"),
      Movie(title: "Batman v Superman: Dawn of Justice", overview: "Fearing the actions of a god-like Super Hero left unchecked...", genres: "Action, Adventure, Sci-Fi", cast: "Ben Affleck, Henry Cavill", director: "Zack Snyder", runtime: "151 min"),
      Movie(title: "Superman Returns", overview: "Superman reappears after a long absence to find the world has moved on...", genres: "Adventure, Action, Sci-Fi", cast: "Brandon Routh, Kate Bosworth", director: "Bryan Singer", runtime: "154 min"),
      Movie(title: "Quantum of Solace", overview: "Quantum of Solace continues the cosmic adventures of James Bond...", genres: "Adventure, Action, Thriller", cast: "Daniel Craig, Olga Kurylenko", director: "Marc Forster", runtime: "106 min"),
    ];
  }

  // Feature 5 & 14: Search logic looking into all metadata fields down to a max count of 10 items
  static List<Movie> queryLocalNlpEngine(String rawQuery, List<Movie> dataset) {
    final cleanQuery = rawQuery.toLowerCase();

    List<Movie> hits = dataset.where((m) {
      return m.title.toLowerCase().contains(cleanQuery) ||
          m.genres.toLowerCase().contains(cleanQuery) ||
          m.overview.toLowerCase().contains(cleanQuery) ||
          m.director.toLowerCase().contains(cleanQuery) ||
          m.cast.toLowerCase().contains(cleanQuery);
    }).toList();

    // Ensure we backfill to provide exactly 10 trending choices as backup
    if (hits.length < 10) {
      for (var movie in dataset) {
        if (!hits.contains(movie) && hits.length < 10) {
          hits.add(movie);
        }
      }
    }
    return hits;
  }
}
