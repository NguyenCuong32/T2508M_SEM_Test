/// A travel destination returned by the `getAllPlace` API.
class Place {
  const Place({
    required this.id,
    required this.name,
    required this.rating,
    required this.imageUrl,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] as int,
      name: json['name'] as String,
      rating: (json['rating'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
    );
  }

  final int id;
  final String name;
  final double rating;
  final String imageUrl;

  Place copyWith({String? imageUrl}) {
    return Place(
      id: id,
      name: name,
      rating: rating,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
