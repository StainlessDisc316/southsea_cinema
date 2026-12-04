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
      'booking_number': 1234,
      'summary': '3 x The Matrix',
      'total': 22.50,
      'date': '01/03/2027 08:00',
    });
  });

  test('database record converts back into a booking', () {
    final Map<String, Object?> record = <String, Object?>{
      'id': 1,
      'booking_number': 1234,
      'summary': '3 x The Matrix',
      'total': 22.50,
      'date': '01/03/2027 08:00',
    };
    final Booking restored = Booking.fromMap(record);
    expect(restored.id, 1);
    expect(restored.bookingNumber, 1234);
    expect(restored.summary, '3 x The Matrix');
    expect(restored.total, 22.50);
    expect(restored.date, '01/03/2027 08:00');
    expect(restored.toMap(), record);
  });

  
  test('whole total converts to a double', () {
    final Map<String, Object?> record = booking.toMap();
    record['total'] = 1;
    final Booking restored = Booking.fromMap(record);
    expect(restored.total, 1.0);
    expect(Booking.fromMap(record).total, isA<double>());
  });
  
}
