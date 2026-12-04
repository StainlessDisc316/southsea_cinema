import 'package:path/path.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite/sqflite.dart';

class CinemaDatabase {
  CinemaDatabase._internal();

  static final CinemaDatabase instance = CinemaDatabase._internal();
  static Database? _database;

  void setDatabase(Database? db) {
    _database = db;
  }

  Future<Database> get database async {
    final Database? cachedDatabase = _database;
    if (cachedDatabase != null) {
      return cachedDatabase;
    }
    final Database db = await _initDB('cinema_data.db');
    _database = db;
    return db;
  }

  Future<Database> _initDB(String fileName) async {
    final String folder = await getDatabasesPath();
    final String filePath = join(folder, fileName);
    final Database db = await openDatabase(
      filePath,
      version: 1,
      onCreate: _createDB,
    );
    return db;
  }

  Future<void> createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS bookings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        booking_number INTEGER NOT NULL,
        summary TEXT NOT NULL,
        total REAL NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }

  Future<void> _createDB(Database db, int version) async {
    await createTables(db, version);
    await db.insert('bookings', <String, Object?>{
      'booking_number': 1001,
      'summary': '3 x The Matrix',
      'total': 22.50,
      'date': '1/3/2027 8:00',
    });
    await db.insert('bookings', <String, Object?>{
      'booking_number': 1002,
      'summary': '1 x The Dark Knight Rises',
      'total': 7.50,
      'date': '19/09/2026 10:00',
    });
  }

  Future<int> insertBooking(Booking booking) async {
    final Database db = await database;
    return db.insert('bookings', booking.toMap());
  }

  Future<List<Booking>> getAllBookings() async {
    final Database db = await database;
    final List<Map<String, Object?>> records = await db.query(
      'bookings',
      orderBy: 'booking_number DESC',
    );
    final List<Booking> bookings = [];
    for (final Map<String, Object?> record in records) {
      bookings.add(Booking.fromMap(record));
    }
    return bookings;
  }

  Future<int> getNextBookingNumber() async {
    final Database db = await database;
    final List<Map<String, Object?>> records = await db.rawQuery(
      'SELECT MAX(booking_number) AS max_num FROM bookings',
    );
    final Object? maxValue = records.first['max_num'];
    if (maxValue == null) {
      return 1001;
    }
    final int currentMax = maxValue as int;
    return currentMax + 1;
  }


  Future<void> close() async {
    final Database? cachedDatabase = _database;
    if (cachedDatabase != null) {
      await cachedDatabase.close();
      _database = null;
    }
  }

}
