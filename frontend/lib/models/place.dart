class Place {
  const Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
  });

  final int id;
  final String name;
  final String imageUrl;
  final double rating;

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
    );
  }
}
