class Place {
  const Place({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUri,
    required this.categories,
  });

  factory Place.fromJson(Map<String, dynamic> json, Uri baseUri) {
    return Place(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      description: json['description'] as String,
      imageUri: baseUri.resolve(json['imagePath'] as String),
      categories: List.unmodifiable(
        (json['categories'] as List).cast<String>(),
      ),
    );
  }

  final String id;
  final String name;
  final String location;
  final String description;
  final Uri imageUri;
  final List<String> categories;
}
