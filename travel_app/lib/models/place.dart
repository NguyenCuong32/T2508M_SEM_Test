class Place {
  final int id;
  final String name;
  final String country;
  final String description;
  final String imageUrl;
  final double rating;
  final bool isPopular;

  Place({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.isPopular,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      isPopular: json['isPopular'] ?? false,
    );
  }
}