import 'travel_offer.dart';

class Place {
  final List<Hotel> hotels;
  final List<Flight> flights;
  const Place(
    this.id,
    this.name,
    this.image,
    this.rating,
    this.favorite, [
    this.hotels = const [],
    this.flights = const [],
  ]);

  final int id;
  final String name;
  final String image;
  final double rating;
  final bool favorite;

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    json['id'] as int,
    json['name'] as String,
    json['image'] as String,
    (json['rating'] as num).toDouble(),
    json['favorite'] as bool,
    [
      for (final h in json['hotels'] ?? [])
        Hotel(
          h['id'],
          h['name'],
          json['name'],
          json['image'],
          h['room'],
          (h['rating'] as num).toDouble(),
          h['price'],
        ),
    ],
    [for (final f in json['flights'] ?? []) Flight.fromJson(f, json['name'])],
  );

  String get category => switch (image) {
    'danang.jpg' || 'phuquoc.jpg' => 'Beach',
    'sapa.jpg' || 'dalat.jpg' || 'halong.jpg' => 'Nature',
    _ => 'City',
  };
}
