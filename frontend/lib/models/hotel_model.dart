/// Represents a hotel returned by `GET /api/hotels/getAllHotel`.
class Hotel {
  const Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.pricePerNight,
    required this.amenities,
  });

  final int id;
  final String name;
  final String location;
  final String imageUrl;
  final double rating;
  final double pricePerNight;
  final String amenities;

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      pricePerNight: (json['pricePerNight'] as num?)?.toDouble() ?? 0.0,
      amenities: (json['amenities'] as String?) ?? '',
    );
  }
}
