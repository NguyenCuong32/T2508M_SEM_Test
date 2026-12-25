import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel_app/controllers/home_controller.dart';
import 'package:tasc_travel_app/pages/home_page.dart';
import 'package:tasc_travel_app/services/place_service.dart';

void main() {
  final sampleJson = jsonEncode([
    {
      'id': 1,
      'name': 'Hoi An',
      'imageUrl': '',
      'rating': 4.0,
      'category': 'Hotels',
      'favorite': true,
    },
    {
      'id': 2,
      'name': 'Sai Gon',
      'imageUrl': '',
      'rating': 4.5,
      'category': 'Flights',
      'favorite': true,
    },
    {
      'id': 3,
      'name': 'Da Nang',
      'imageUrl': '',
      'rating': 4.8,
      'category': 'Hotels',
      'favorite': false,
    },
  ]);

  test('PlaceService.getAllPlace fetches and parses destinations', () async {
    final mockClient = MockClient((request) async {
      expect(request.url.path, '/getAllPlace');
      return http.Response(sampleJson, 200);
    });

    final service = PlaceService(
      client: mockClient,
      baseUrl: 'http://localhost:8080',
    );
    final places = await service.getAllPlace();

    expect(places.length, 3);
    expect(places[0].name, 'Hoi An');
    expect(places[0].rating, 4.0);
    expect(places[0].isFavorite, true);
    expect(places[1].name, 'Sai Gon');
    expect(places[1].rating, 4.5);
  });

  testWidgets('HomePage loads Popular Destinations via controller and filters',
      (tester) async {
    final mockClient = MockClient((request) async {
      return http.Response(sampleJson, 200);
    });
    final controller = HomeController(
      placeService: PlaceService(
        client: mockClient,
        baseUrl: 'http://localhost:8080',
      ),
    );

    await tester.pumpWidget(
      MaterialApp(home: HomePage(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Sai Gon'), findsOneWidget);
    expect(find.text('4.0'), findsOneWidget);
    expect(find.text('4.5'), findsOneWidget);

    await tester.tap(find.text('Flights'));
    await tester.pumpAndSettle();
    expect(find.text('Sai Gon'), findsOneWidget);
    expect(find.text('Hoi An'), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Sai Gon'), findsOneWidget);
  });
}
