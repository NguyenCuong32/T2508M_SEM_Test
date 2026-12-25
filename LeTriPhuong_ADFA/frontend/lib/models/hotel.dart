/// A hotel returned by the `getAllHotel` API.
class Hotel {
  const Hotel({
    required this.name,
    required this.city,
    required this.stars,
    required this.pricePerNight,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      name: json['name'] as String,
      city: json['city'] as String,
      stars: json['stars'] as int,
      pricePerNight: json['pricePerNight'] as int,
    );
  }

  final String name;
  final String city;
  final int stars;
  final int pricePerNight;
}
