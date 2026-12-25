class Place {
  final int id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final double rating;
  final String category;
  final double price;
  final bool isFavorite;

  const Place({
    required this.id,
    required this.name,
    this.location = '',
    this.description = '',
    required this.imageUrl,
    required this.rating,
    this.category = 'All',
    this.price = 0.0,
    this.isFavorite = false,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      category: (json['category'] as String?) ?? 'All',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      isFavorite:
          (json['isFavorite'] as bool?) ?? (json['favorite'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'category': category,
      'price': price,
      'isFavorite': isFavorite,
    };
  }

  Place copyWith({
    int? id,
    String? name,
    String? location,
    String? description,
    String? imageUrl,
    double? rating,
    String? category,
    double? price,
    bool? isFavorite,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
