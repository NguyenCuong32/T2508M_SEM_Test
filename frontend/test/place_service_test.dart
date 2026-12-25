import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel/services/place_service.dart';

void main() {
  test('getAllPlace fetches and decodes list of places', () async {
    final client = MockClient((request) async {
      expect(request.url.path, '/api/places/getAllPlace');
      return http.Response(
        jsonEncode([
          {
            'id': 1,
            'name': 'Hoi An',
            'location': 'Quang Nam, Vietnam',
            'description': 'Ancient town.',
            'imageUrl': '/images/hoi_an.png',
            'rating': 4.0,
            'category': 'Hotels',
            'price': 120.0,
            'isFavorite': true,
          },
          {
            'id': 2,
            'name': 'Sai Gon',
            'location': 'Ho Chi Minh City, Vietnam',
            'description': 'Vibrant metropolis.',
            'imageUrl': '/images/sai_gon.png',
            'rating': 4.5,
            'category': 'Flights',
            'price': 145.0,
            'isFavorite': true,
          },
        ]),
        200,
      );
    });

    final service = PlaceService(client: client);
    final places = await service.getAllPlace();

    expect(places.length, 2);
    expect(places[0].name, 'Hoi An');
    expect(places[1].name, 'Sai Gon');
    expect(places[1].rating, 4.5);
  });

  test('getAllPlace throws on non-200 HTTP status', () async {
    final client = MockClient(
      (request) async => http.Response('Internal Server Error', 500),
    );
    final service = PlaceService(client: client);

    expect(service.getAllPlace(), throwsException);
  });
}
