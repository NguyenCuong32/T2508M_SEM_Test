import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel/models/place.dart';

void main() {
  test('Place.fromJson parses fields correctly', () {
    final place = Place.fromJson({
      'id': 1,
      'name': 'Hoi An',
      'location': 'Quang Nam, Vietnam',
      'description': 'Ancient lantern town.',
      'imageUrl': '/images/hoi_an.png',
      'rating': 4,
      'category': 'Hotels',
      'price': 120,
      'isFavorite': true,
    });

    expect(place.id, 1);
    expect(place.name, 'Hoi An');
    expect(place.location, 'Quang Nam, Vietnam');
    expect(place.imageUrl, '/images/hoi_an.png');
    expect(place.rating, 4.0);
    expect(place.category, 'Hotels');
    expect(place.price, 120.0);
    expect(place.isFavorite, isTrue);
  });

  test('Place.copyWith updates selected fields cleanly', () {
    const original = Place(
      id: 2,
      name: 'Sai Gon',
      imageUrl: '/images/sai_gon.png',
      rating: 4.5,
      isFavorite: false,
    );

    final updated = original.copyWith(isFavorite: true);

    expect(updated.id, 2);
    expect(updated.name, 'Sai Gon');
    expect(updated.isFavorite, isTrue);
  });
}
