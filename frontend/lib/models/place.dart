class Place {
  const Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    this.highlight = '',
    this.stayArea = '',
    this.airport = '',
  });

  final int id;
  final String name;
  final String imageUrl;
  final double rating;
  final String highlight, stayArea, airport;

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    highlight: json['highlight'] as String? ?? '',
    stayArea: json['stayArea'] as String? ?? '',
    airport: json['airport'] as String? ?? '',
    id: json['id'] as int,
    name: json['name'] as String,
    imageUrl: json['imageUrl'] as String,
    rating: (json['rating'] as num).toDouble(),
  );
}
