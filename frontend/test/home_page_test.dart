import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel/models/place.dart';
import 'package:tasc_travel/pages/home_page.dart';
import 'package:tasc_travel/services/place_service.dart';

class FakePlaceService extends PlaceService {
  int callCount = 0;
  final Completer<List<Place>> completer = Completer<List<Place>>();
  List<Place> nextResult = const [];

  @override
  Future<List<Place>> getAllPlace() async {
    callCount++;
    if (callCount == 1) {
      return completer.future;
    }
    return nextResult;
  }
}

void main() {
  testWidgets('HomePage shows loading, error retry, and dynamic data', (
    tester,
  ) async {
    final service = FakePlaceService();
    service.nextResult = const [
      Place(
        id: 1,
        name: 'Hoi An',
        location: 'Quang Nam, Vietnam',
        description: 'Ancient lantern town.',
        imageUrl: 'assets/images/hoi_an.png',
        rating: 4.0,
        category: 'Hotels',
        price: 120.0,
        isFavorite: true,
      ),
    ];

    await tester.pumpWidget(MaterialApp(home: HomePage(placeService: service)));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    service.completer.completeError(Exception('Network offline'));
    await tester.pumpAndSettle();

    expect(find.text('Unable to load destinations'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('4.0'), findsOneWidget);
    expect(service.callCount, 2);
  });

  testWidgets('Popular Destinations area scrolls and filters cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final service = FakePlaceService();
    service.completer.complete(
      List.generate(
        8,
        (index) => Place(
          id: index + 1,
          name: 'Place $index',
          location: 'Vietnam',
          description: 'Scenic spot $index',
          imageUrl: 'assets/images/hoi_an.png',
          rating: 4.0 + (index * 0.1),
          category: index.isEven ? 'Hotels' : 'Flights',
          price: 100.0 + index * 10,
          isFavorite: index == 0,
        ),
      ),
    );

    await tester.pumpWidget(MaterialApp(home: HomePage(placeService: service)));
    await tester.pumpAndSettle();

    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.text('Place 0'), findsOneWidget);
    expect(find.text('Place 7').hitTestable(), findsNothing);

    await tester.drag(find.byType(GridView), const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(find.text('Place 7').hitTestable(), findsOneWidget);

    await tester.tap(find.text('Hotels'));
    await tester.pumpAndSettle();
    expect(find.text('Place 1'), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('Place 0'), findsOneWidget);
  });
}
