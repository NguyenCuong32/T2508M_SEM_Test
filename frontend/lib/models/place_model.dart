/// Represents a travel destination returned by the TASC Travel backend API.
class Place {
  final int id;
  final String name;
  final String imageUrl;
  final double rating;
  bool isFavorite;

  Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    this.isFavorite = false,
  });

  /// Creates a [Place] instance from a JSON map.
  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      isFavorite: (json['isFavorite'] as bool?) ?? false,
    );
  }

  /// Converts this [Place] instance into a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'isFavorite': isFavorite,
    };
  }
}
