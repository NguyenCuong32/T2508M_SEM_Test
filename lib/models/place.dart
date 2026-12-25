class Place {
  final int id;
  final String name;
  final String imageUrl;
  final double rating;
  final bool isFavorite;

  const Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.isFavorite,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      isFavorite: json['favorite'] as bool? ?? json['isFavorite'] as bool? ?? false,
    );
  }
}
