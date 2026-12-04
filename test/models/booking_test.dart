import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/booking.dart';

void main() {
  const Booking booking = Booking(
    bookingNumber: 1234,
    summary: '3 x The Matrix',
    total: 22.50,
    date: '01/03/2027 08:00',
  );

  test('Bookings omit ids and convert to a map', () {
    expect(booking.id, isNull);
    expect(booking.toMap(), <String, Object?>{
      'booking_number': 1234,
      'summary': '3 x The Matrix',
      'total': 22.50,
      'date': '01/03/2027 08:00',
    });
  });

}