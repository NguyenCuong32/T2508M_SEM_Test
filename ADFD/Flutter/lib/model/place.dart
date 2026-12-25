class Place {
    final int id;
    final String name;
    final String imageUrl;
    final double rating;
    final bool isFavorite;

    Place({
        required this.id,
        required this.name,
        required this.imageUrl,
        required this.rating,
        required this.isFavorite,
    });

    factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] as int,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }
}