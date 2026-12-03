class Movie {
  final String id;
  final String title;
  final String yearReleased;
  final String rating;
  final String room;
  final String screeningDate;
  final String screeningTime;
  final String synopsis;
  final double adultPrice;
  final String imagePath;

  const Movie({
    required this.id,
    required this.title,
    required this.yearReleased,
    required this.rating,
    required this.room,
    required this.screeningDate,
    required this.screeningTime,
    required this.synopsis,
    required this.adultPrice,
    required this.imagePath,
  });

  String get formattedPrice => '£${adultPrice.toStringAsFixed(2)}';

  factory Movie.fromJson(Map<String, dynamic> json) {
    final double adultPrice = (json['adultPrice'] as num).toDouble();

    return Movie(
      id: json['id'] as String,
      title: json['title'] as String,
      yearReleased: json['yearReleased'] as String,
      rating: json['rating'] as String,
      room: json['room'] as String,
      screeningDate: json['screeningDate'] as String,
      screeningTime: json['screeningTime'] as String,
      synopsis: json['synopsis'] as String,
      adultPrice: adultPrice,
      imagePath: json['imagePath'] as String,
    );
  }
 
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'yearReleased': yearReleased,
      'rating': rating,
      'room': room,
      'screeningDate': screeningDate,
      'screeningTime': screeningTime,
      'synopsis': synopsis,
      'adultPrice': adultPrice,
      'imagePath': imagePath,
    };
  }

}




