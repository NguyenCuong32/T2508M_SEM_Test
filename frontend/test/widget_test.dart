import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel_app/models/place.dart';
import 'package:tasc_travel_app/pages/home_page.dart';
import 'package:tasc_travel_app/services/place_service.dart';

void main() {
  test('Place.fromJson parses API payload accurately', () {
    final json = {
      'id': 1,
      'name': 'Hoi An',
      'location': 'Quang Nam, Vietnam',
      'imageUrl': 'https://example.com/hoian.jpg',
      'rating': 4.0,
      'category': 'Hotels',
      'price': 120.0,
      'description': 'Ancient town',
      'isFavorite': true,
    };

    final place = Place.fromJson(json);

    expect(place.id, 1);
    expect(place.name, 'Hoi An');
    expect(place.rating, 4.0);
    expect(place.isFavorite, true);
  });

  testWidgets('HomePage loads and displays dynamic places from getAllPlace',
      (WidgetTester tester) async {
    final mockClient = MockClient((request) async {
      final body = jsonEncode([
        {
          'id': 1,
          'name': 'Hoi An',
          'location': 'Quang Nam, Vietnam',
          'imageUrl': '',
          'rating': 4.0,
          'category': 'Hotels',
          'price': 120.0,
          'description': 'Ancient town',
          'isFavorite': true,
        },
        {
          'id': 2,
          'name': 'Sai Gon',
          'location': 'Ho Chi Minh City, Vietnam',
          'imageUrl': '',
          'rating': 4.5,
          'category': 'Flights',
          'price': 180.0,
          'description': 'Vibrant city',
          'isFavorite': false,
        },
      ]);
      return http.Response(body, 200);
    });

    final service = PlaceService(client: mockClient);

    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(placeService: service),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Sai Gon'), findsOneWidget);
  });
}
