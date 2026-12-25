/// Data model representing a popular destination returned by the backend API.
class Place {
  final int id;
  final String name;
  final String imageUrl;
  final double rating;
  final String category;
  final bool isFavorite;

  const Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.category,
    required this.isFavorite,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      category: (json['category'] as String?) ?? 'All',
      isFavorite: (json['isFavorite'] ?? json['favorite']) as bool? ?? false,
    );
  }

  Place copyWith({
    int? id,
    String? name,
    String? imageUrl,
    double? rating,
    String? category,
    bool? isFavorite,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
