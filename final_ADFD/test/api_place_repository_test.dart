import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:final_adfd/core/config/api_config.dart';
import 'package:final_adfd/core/exceptions/place_api_exception.dart';
import 'package:final_adfd/repositories/api_place_repository.dart';

void main() {
  const testConfig = ApiConfig(baseUrl: 'http://localhost:8080');

  test('ApiPlaceRepository fetches and parses JSON array from getAllPlace', () async {
    final mockClient = MockClient((request) async {
      expect(request.url.path, '/api/places/getAllPlace');
      return http.Response(
        json.encode([
          {
            'id': '1',
            'name': 'Hoi An',
            'imageUrl': 'https://example.com/hoian.jpg',
            'rating': 4.0,
            'category': 'Hotels',
          },
          {
            'id': '2',
            'name': 'Sai Gon',
            'imageUrl': 'https://example.com/saigon.jpg',
            'rating': 4.5,
            'category': 'Flights',
          },
        ]),
        200,
      );
    });

    final repository = ApiPlaceRepository(config: testConfig, httpClient: mockClient);
    final places = await repository.getAllPlace();

    expect(places.length, 2);
    expect(places[0].name, 'Hoi An');
    expect(places[0].rating, 4.0);
    expect(places[0].category, 'Hotels');
    expect(places[1].name, 'Sai Gon');
    expect(places[1].rating, 4.5);
  });

  test('ApiPlaceRepository throws PlaceApiException on non-200 status', () async {
    final mockClient = MockClient((request) async {
      return http.Response('Internal Server Error', 500);
    });

    final repository = ApiPlaceRepository(config: testConfig, httpClient: mockClient);

    expect(
      () => repository.getAllPlace(),
      throwsA(
        isA<PlaceApiException>().having((e) => e.statusCode, 'statusCode', 500),
      ),
    );
  });

  test('ApiPlaceRepository throws PlaceApiException on invalid JSON payload', () async {
    final mockClient = MockClient((request) async {
      return http.Response('{"not":"a list"}', 200);
    });

    final repository = ApiPlaceRepository(config: testConfig, httpClient: mockClient);

    expect(
      () => repository.getAllPlace(),
      throwsA(isA<PlaceApiException>()),
    );
  });
}
