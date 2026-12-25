import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel/models/place.dart';
import 'package:tasc_travel/pages/home_page.dart';
import 'package:tasc_travel/services/place_service.dart';

/// Answers each call with the next queued result.
class FakePlaceService extends PlaceService {
  FakePlaceService(this.results);

  final List<Object> results;

  @override
  Future<List<Place>> getAllPlace() async {
    final result = results.removeAt(0);
    if (result is List<Place>) return result;
    throw result;
  }
}

const hoiAn = Place(id: 1, name: 'Hoi An', rating: 4, imageUrl: '');

void main() {
  Future<void> pumpHome(WidgetTester tester, List<Object> results) async {
    await tester.pumpWidget(
      MaterialApp(home: HomePage(placeService: FakePlaceService(results))),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows places loaded from the service', (tester) async {
    await pumpHome(tester, [
      [hoiAn],
    ]);

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('4.0'), findsOneWidget);
  });

  testWidgets('shows an error and reloads on Retry', (tester) async {
    await pumpHome(tester, [
      Exception('offline'),
      [hoiAn],
    ]);
    expect(find.text('Could not load destinations'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Hoi An'), findsOneWidget);
  });

  testWidgets('says so when there are no places', (tester) async {
    await pumpHome(tester, [<Place>[]]);

    expect(find.text('No destinations yet'), findsOneWidget);
  });

  testWidgets('fits a 360x640 screen with the keyboard open', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 640);
    addTearDown(tester.view.reset);

    await pumpHome(tester, [
      [hoiAn],
    ]);
    expect(tester.takeException(), isNull);

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
