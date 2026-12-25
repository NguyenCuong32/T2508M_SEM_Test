class Place {
  final int id;
  final String name;
  final String location;
  final String imageUrl;
  final double rating;
  final String category;
  final double price;
  final String description;
  final bool isFavorite;

  const Place({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.category,
    required this.price,
    required this.description,
    required this.isFavorite,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      category: (json['category'] as String?) ?? 'All',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: (json['description'] as String?) ?? '',
      isFavorite: (json['isFavorite'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'imageUrl': imageUrl,
      'rating': rating,
      'category': category,
      'price': price,
      'description': description,
      'isFavorite': isFavorite,
    };
  }

  Place copyWith({
    int? id,
    String? name,
    String? location,
    String? imageUrl,
    double? rating,
    String? category,
    double? price,
    String? description,
    bool? isFavorite,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      price: price ?? this.price,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
