class Booking {
  final int? id;
  final num bookingNumber;
  final String summary;
  final double total;
  final String date;

  const Booking({
    this.id,
    required this.bookingNumber,
    required this.summary,
    required this.total,
    required this.date,
  });

  factory Booking.fromMap(Map<String, Object?> map) {
    final num bookingNumber = map['bookingNumber'] as num;
    final String summary = map['summary'] as String;
    final num totalNumber = map['total'] as num;
    final double total = totalNumber.toDouble();
    final String date = map['date'] as String;

    return Booking(
      id: map['id'] as int?,
      bookingNumber: bookingNumber,
      summary: summary,
      total: total,
      date: date,
    );
  }

  Map<String, Object?> toMap() {
    final Map<String, Object?> data = <String, Object?>{
      'bookingNumber': bookingNumber,
      'summary': summary,
      'total': total,
      'date': date,
    };
    if (id != null) {
      data['id'] = id;
    }
    return data;
  }
}
