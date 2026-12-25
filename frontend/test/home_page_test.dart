import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel/models/place.dart';
import 'package:travel/pages/home_page.dart';
import 'package:travel/services/place_service.dart';

class TestService extends PlaceService {
  int requests = 0;
  final first = Completer<List<Place>>();

  @override
  Future<List<Place>> getAllPlace() async {
    requests++;
    return requests == 1 ? first.future : <Place>[];
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  testWidgets('shows loading, error and empty results after retry', (
    tester,
  ) async {
    final service = TestService();
    await tester.pumpWidget(MaterialApp(home: HomePage(service: service)));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    service.first.completeError(Exception('Offline'));
    await tester.pumpAndSettle();
    expect(find.text('Could not load destinations.'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('No destinations available.'), findsOneWidget);
    expect(service.requests, 2);
  });

  testWidgets('renders API fields and scrolls without reloading', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final service = TestService();
    await tester.pumpWidget(MaterialApp(home: HomePage(service: service)));
    service.first.complete(
      List.generate(
        8,
        (index) => Place.fromJson({
          'id': index,
          'name': 'City $index',
          'rating': 4,
          'imageUrl': 'assets/images/hoi_an.jpg',
        }),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('City 0'), findsOneWidget);
    expect(find.text('4.0'), findsWidgets);
    expect(find.text('City 7').hitTestable(), findsNothing);
    await tester.drag(find.byType(GridView), const Offset(0, -540));
    await tester.pumpAndSettle();
    expect(find.text('City 7').hitTestable(), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(service.requests, 1);
  });
  testWidgets('search, details, saved places and category tips', (
    tester,
  ) async {
    final service = TestService();
    service.first.complete(const [
      Place(
        id: 1,
        name: 'Hoi An',
        imageUrl: 'assets/images/hoi_an.jpg',
        rating: 4,
        stayArea: 'Cam Pho',
        airport: 'Da Nang (DAD)',
        highlight: 'Ancient Town',
      ),
      Place(
        id: 2,
        name: 'Da Nang',
        imageUrl: 'assets/images/da_nang.jpg',
        rating: 4.8,
      ),
    ]);
    await tester.pumpWidget(MaterialApp(home: HomePage(service: service)));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Highest rated'));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('Da Nang')).dx,
      lessThan(tester.getTopLeft(find.text('Hoi An')).dx),
    );
    await tester.enterText(find.byType(TextField), 'Hội An');
    await tester.pumpAndSettle();
    expect(find.text('Da Nang'), findsNothing);
    await tester.tap(find.text('Hotels'));
    await tester.pumpAndSettle();
    expect(find.text('Cam Pho'), findsOneWidget);
    await tester.tap(find.text('Flights'));
    await tester.pumpAndSettle();
    expect(find.text('Da Nang (DAD)'), findsOneWidget);
    await tester.tap(find.text('Hoi An'));
    await tester.pumpAndSettle();
    expect(find.text('Ancient Town'), findsOneWidget);
    await tester.ensureVisible(find.text('Save destination'));
    await tester.tap(find.text('Save destination'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Da Nang'), findsNothing);
    expect((await SharedPreferences.getInstance()).getStringList('favorites'), [
      '1',
    ]);
    await tester.tap(find.byTooltip('Unsave Hoi An'));
    await tester.pumpAndSettle();
    expect(find.text('Tap a heart to save a place.'), findsOneWidget);
    expect(service.requests, 1);
  });
}
