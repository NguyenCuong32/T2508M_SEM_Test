class Place {
  const Place(this.id, this.name, this.image, this.rating, this.favorite);

  final int id;
  final String name;
  final String image;
  final double rating;
  final bool favorite;

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    json['id'] as int,
    json['name'] as String,
    json['image'] as String,
    (json['rating'] as num).toDouble(),
    json['favorite'] as bool,
  );

  String get category => switch (image) {
    'danang.jpg' || 'phuquoc.jpg' => 'Beach',
    'sapa.jpg' || 'dalat.jpg' || 'halong.jpg' => 'Nature',
    _ => 'City',
  };
}
