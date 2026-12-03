import 'package:southsea_cinema/models/movie.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class MovieRepository {
  List<Movie>? _cachedMovies;
  List<Movie> getMovies() {
      final List<Movie>? cachedMovies = _cachedMovies;
    if (cachedMovies != null) {
      return cachedMovies;
    }

    return const [
      Movie(
        id: 'dark-knight-rises',
        title: 'THE DARK KNIGHT RISES',
        yearReleased: '2012',
        rating: '12A',
        room: 'Southsea Cinema Room',
        screeningDate: 'Friday 16 Oct 2026',
        screeningTime: '15:00',
        synopsis:
            'Bane, an imposing terrorist, attacks Gotham City and disrupts '
            'its eight-year-long period of peace. This forces Bruce Wayne to '
            'come out of hiding and don the cape and cowl of Batman again.',
        adultPrice: 7.50,
        imagePath: 'assets/images/dknight_poster2.jpg',
      ),
      Movie(
        id: 'the-matrix',
        title: 'THE MATRIX',
        yearReleased: '1999',
        rating: '15',
        room: 'Southsea Cinema Room',
        screeningDate: 'Friday 16 Oct 2026',
        screeningTime: '18:00',
        synopsis:
            'A computer hacker discovers that his life is nothing more than '
            'an elaborate simulation run by an evil AI.',
        adultPrice: 7.50,
        imagePath: 'assets/images/matrix_poster.jpg',
      ),
    ];
  }

  Movie? getMovieById(String id) {
    for (final movie in getMovies()) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }


  Future<List<Movie>> loadMoviesFromAsset({
    String assetPath = 'assets/data/movies.json',
  }) async {
    final String jsonString = await rootBundle.loadString(assetPath);
    final dynamic decodedData = jsonDecode(jsonString);
    final List<dynamic> jsonList = decodedData as List<dynamic>;
    final List<Movie> loadedMovies = [];

    for (final dynamic item in jsonList) {
      final Map<String, dynamic> itemMap = item as Map<String, dynamic>;
      final Movie movie = Movie.fromJson(itemMap);
      loadedMovies.add(movie);
    }

    _cachedMovies = loadedMovies;
    return loadedMovies;
  }
}