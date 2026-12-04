import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/booking.dart';

void main() {
  const Booking booking = Booking(
    bookingNumber: 1234,
    summary: '3 x The Matrix',
    total: 22.50,
    date: '01/03/2027 08:00',
  );

  test('New bookings omit ids and convert to a map', () {
    expect(booking.id, isNull);
    expect(booking.toMap(), <String, Object?>{
      'bookingNumber': 1234,
      'summary': '3 x The Matrix',
      'total': 22.50,
      'date': '01/03/2027 08:00',
    });
  });

  test('database row converts back into a booking', () {
    final Map<String, Object?> row = <String, Object?>{
      'id': 1,
      'bookingNumber': 1234,
      'summary': '3 x The Matrix',
      'total': 22.50,
      'date': '01/03/2027 08:00',
    };
    final Booking restored = Booking.fromMap(row);
    expect(restored.id, 1);
    expect(restored.bookingNumber, 1234);
    expect(restored.summary, '3 x The Matrix');
    expect(restored.total, 22.50);
    expect(restored.date, '01/03/2027 08:00');
    expect(restored.toMap(), row);
  });

  
  test('whole total converts to a double', () {
    final Map<String, Object?> row = booking.toMap();
    row['total'] = 1;
    final Booking restored = Booking.fromMap(row);
    expect(restored.total, 1.0);
    expect(Booking.fromMap(row).total, isA<double>());
  });
  
}
