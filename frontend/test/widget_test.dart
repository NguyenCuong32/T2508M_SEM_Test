import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel/models/place_model.dart';
import 'package:tasc_travel/pages/home_page.dart';
import 'package:tasc_travel/services/place_service.dart';

class _FakePlaceService extends PlaceService {
  @override
  Future<List<Place>> getAllPlaces() async {
    return [
      Place(
        id: 1,
        name: 'Hoi An',
        imageUrl: 'https://example.com/hoian.jpg',
        rating: 4.0,
        isFavorite: true,
      ),
      Place(
        id: 2,
        name: 'Sai Gon',
        imageUrl: 'https://example.com/saigon.jpg',
        rating: 4.5,
        isFavorite: false,
      ),
    ];
  }
}

void main() {
  testWidgets('HomePage renders header, categories, and destinations', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(placeService: _FakePlaceService()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Where are you going next?'), findsOneWidget);
    expect(find.text('Hotels'), findsOneWidget);
    expect(find.text('Flights'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Sai Gon'), findsOneWidget);
    expect(find.text('HOME'), findsOneWidget);
  });
}
