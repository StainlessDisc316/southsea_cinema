import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/database/cinema_database.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUp(() async {
    sqfliteFfiInit();
    final Database database = await databaseFactoryFfiNoIsolate.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: CinemaDatabase.instance.createTables,
      ),
    );
    CinemaDatabase.instance.setDatabase(database);
  });

  tearDown(() async {
    await CinemaDatabase.instance.close();
  });

  Booking buildBooking(int bookingNumber, {String summary = '3 x The Matrix'}) {
    return Booking(
      bookingNumber: bookingNumber,
      summary: summary,
      total: 22.5,
      date: '01/01/2026 10:00',
    );
  }

  test('Stores newly created booking and returns information', () async {
    final int id = await CinemaDatabase.instance.insertBooking(
      buildBooking(1001));
    final List<Booking> bookings = 
      await CinemaDatabase.instance.getAllBookings();
    expect(bookings.length, 1);
    expect(bookings[0].id, id);
    expect(bookings[0].bookingNumber, 1001);
    expect(bookings[0].summary, '3 x The Matrix');
    expect(bookings[0].date, '01/01/2026 10:00');
    expect(bookings[0].total, 22.5);
  });

  test('New bookings omit id before database insertion', () {
    const Booking booking = Booking(
      bookingNumber: 1001,
      summary: '3 x The Matrix',
      total: 22.5,
      date: '01/03/2027 8:00',
    );

    final Map<String, Object?> map = booking.toMap();

    expect(booking.id, isNull);
    expect(map.containsKey('id'), isFalse);
  });


  test('Stored booking includes its database id in the map', () {
    const Booking booking = Booking(
      id: 42,
      bookingNumber: 1084,
      summary: '2 x The Dark Knight Rises',
      total: 15.0,
      date: '12/11/2026 19:30',
    );

    final Map<String, Object?> map = booking.toMap();

    expect(map['id'], 42);
    expect(map['booking_number'], 1084);
  });

}

