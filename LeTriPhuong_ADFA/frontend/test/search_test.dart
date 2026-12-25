import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel/pages/home_page.dart';
import 'package:tasc_travel/services/place_service.dart';
import 'package:tasc_travel/utils/search.dart';

const places =
    '[{"id":1,"name":"Hoi An","rating":4.0,"imageUrl":"/a.png"},'
    '{"id":2,"name":"Da Nang","rating":4.6,"imageUrl":"/b.png"}]';

void main() {
  test('matchesSearch ignores case, accents and spaces', () {
    expect(matchesSearch('Hoi An', ''), isTrue);
    expect(matchesSearch('Hoi An', 'hoian'), isTrue);
    expect(matchesSearch('Hoi An', 'HỘI AN'), isTrue);
    expect(matchesSearch('Da Nang', 'đà nẵng'), isTrue);
    expect(matchesSearch('Hoi An', 'nang'), isFalse);
  });

  testWidgets('typing filters the destinations and clearing restores them', (
    tester,
  ) async {
    final client = MockClient((_) async => http.Response(places, 200));
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(placeService: PlaceService(client: client)),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'nang');
    await tester.pumpAndSettle();
    expect(find.text('Da Nang'), findsOneWidget);
    expect(find.text('Hoi An'), findsNothing);

    await tester.enterText(find.byType(TextField), 'tokyo');
    await tester.pumpAndSettle();
    expect(find.text('No destinations match'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Da Nang'), findsOneWidget);
  });
}
