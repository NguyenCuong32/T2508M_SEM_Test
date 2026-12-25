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
  testWidgets('HomePage renders all tabs and supports navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(placeService: _FakePlaceService()),
      ),
    );
    await tester.pumpAndSettle();

    // Home tab checks
    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Where are you going next?'), findsOneWidget);
    expect(find.text('Hotels'), findsOneWidget);
    expect(find.text('Flights'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.text('Hoi An'), findsWidgets);
    expect(find.text('Sai Gon'), findsWidgets);
    expect(find.text('HOME'), findsOneWidget);

    // Switch to Search tab
    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Explore & Search'), findsOneWidget);

    // Switch to Trips tab
    await tester.tap(find.byIcon(Icons.business_center_rounded));
    await tester.pumpAndSettle();
    expect(find.text('My Trips'), findsOneWidget);

    // Switch to Profile tab
    await tester.tap(find.byIcon(Icons.person_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Luyen Viet Hao'), findsOneWidget);
  });
}
