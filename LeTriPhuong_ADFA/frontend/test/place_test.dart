import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel/models/place.dart';

void main() {
  test('fromJson reads every field and accepts an integer rating', () {
    final place = Place.fromJson({
      'id': 1,
      'name': 'Hoi An',
      'rating': 4,
      'imageUrl': '/images/hoi-an.png',
    });

    expect(place.id, 1);
    expect(place.name, 'Hoi An');
    expect(place.rating, 4.0);
    expect(place.imageUrl, '/images/hoi-an.png');
  });
}
