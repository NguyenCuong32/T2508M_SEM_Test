class Place {
  const Place({
    required this.id,
    required this.name,
    required this.country,
    required this.rating,
    required this.imageUrl,
    required this.isFavorite,
  });

  final int id;
  final String name;
  final String country;
  final double rating;
  final String imageUrl;
  final bool isFavorite;

  factory Place.fromJson(Map<String, dynamic> json) => Place(
        id: json['id'] as int,
        name: json['name'] as String,
        country: json['country'] as String,
        rating: (json['rating'] as num).toDouble(),
        imageUrl: json['imageUrl'] as String,
        isFavorite: json['isFavorite'] as bool? ?? false,
      );
}
