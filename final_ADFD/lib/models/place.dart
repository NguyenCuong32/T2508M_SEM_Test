/// Immutable domain model representing a travel destination.
class Place {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final String category;
  final String location;
  final String description;
  final double price;

  const Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    this.category = 'All',
    this.location = 'Vietnam',
    this.description = '',
    this.price = 99.0,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'].toString(),
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      category: (json['category'] as String?) ?? 'All',
      location: (json['location'] as String?) ?? 'Vietnam',
      description: (json['description'] as String?) ?? '',
      price: json['price'] != null ? (json['price'] as num).toDouble() : 99.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'category': category,
      'location': location,
      'description': description,
      'price': price,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Place &&
        other.id == id &&
        other.name == name &&
        other.imageUrl == imageUrl &&
        other.rating == rating &&
        other.category == category &&
        other.location == location &&
        other.description == description &&
        other.price == price;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        imageUrl,
        rating,
        category,
        location,
        description,
        price,
      );

  @override
  String toString() =>
      'Place(id: $id, name: $name, rating: $rating, category: $category, price: $price)';
}
