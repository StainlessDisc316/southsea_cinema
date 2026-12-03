import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  group('Movie model tests', () {
    test('Assigns Movie constructor values and formats whole-pound price', () {
      const movie = Movie(
        id: 'test',
        title: 'Test Movie',
        yearReleased: '2026',
        rating: 'PG',
        room: 'Southsea Cinema Room',
        screeningDate: '2026-01-01',
        screeningTime: '18:00',
        synopsis: 'A test movie synopsis.',
        adultPrice: 5.0,
        imagePath: 'assets/images/test.jpg',
      );

      expect(movie.id, 'test');
      expect(movie.title, 'Test Movie');
      expect(movie.yearReleased, '2026');
      expect(movie.rating, 'PG');
      expect(movie.room, 'Southsea Cinema Room');
      expect(movie.screeningDate, '2026-01-01');
      expect(movie.screeningTime, '18:00');
      expect(movie.synopsis, 'A test movie synopsis.');
      expect(movie.adultPrice, 5.0);
      expect(movie.imagePath, 'assets/images/test.jpg');
      expect(movie.formattedPrice, '£5.00');
    });

    test('Accurately formats decimal price', () {
      const movie = Movie(
        id: 'test2',
        title: 'Test Movie 2',
        yearReleased: '2026',
        rating: 'PG',
        room: 'Southsea Cinema Room',
        screeningDate: '2026-01-01',
        screeningTime: '18:00',
        synopsis: 'A test movie synopsis.',
        adultPrice: 5.5,
        imagePath: 'assets/images/test.jpg',
      );

      expect(movie.formattedPrice, '£5.50');
    });


    test('JSON conversion preserves all Movie properties', () {
      final Map<String, dynamic> data = <String, dynamic>{
        'id': 'json-voorhees-is-kil?',
        'title': 'JSON Voorhees is kil?',
        'yearReleased': '2026',
        'rating': 'PG',
        'room': 'Southsea Cinema Room',
        'screeningDate': '2026-01-01',
        'screeningTime': '18:00',
        'synopsis': 'A test movie synopsis.',
        'adultPrice': 6.5,
        'imagePath': 'assets/images/test.jpg',
      };

      final Movie movie = Movie.fromJson(data);
      expect(movie.id, 'json-voorhees-is-kil?');
      expect(movie.title, 'JSON Voorhees is kil?');
      expect(movie.yearReleased, '2026');
      expect(movie.rating, 'PG');
      expect(movie.room, 'Southsea Cinema Room');
      expect(movie.screeningDate, '2026-01-01');
      expect(movie.screeningTime, '18:00');
      expect(movie.synopsis, 'A test movie synopsis.');
      expect(movie.adultPrice, 6.5);
      expect(movie.imagePath, 'assets/images/test.jpg');
    });

    test('JSON conversion handles whole number prices', () {
      final Map<String, dynamic> data = <String, dynamic>{
        'id': 'json-voorhees-returns',
        'title': 'JSON Voorhees Returns',
        'yearReleased': '2026',
        'rating': 'PG',
        'room': 'Southsea Cinema Room',
        'screeningDate': '2026-01-01',
        'screeningTime': '18:00',
        'synopsis': 'A test movie synopsis.',
        'adultPrice': 6,
        'imagePath': 'assets/images/test.jpg',
      };

      final Movie movie = Movie.fromJson(data);
      expect(movie.adultPrice, 6.0);
      expect(movie.adultPrice, isA<double>());
    });

  });
  
}
