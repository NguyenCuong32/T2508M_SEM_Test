import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel/pages/home_page.dart';
import 'package:tasc_travel/services/place_service.dart';
import 'package:tasc_travel/widgets/place_card.dart';

const places =
    '[{"id":1,"name":"Hoi An","rating":4.0,"imageUrl":"/a.png"},'
    '{"id":2,"name":"Sai Gon","rating":4.5,"imageUrl":"/b.png"}]';

void main() {
  Color? heartColor(WidgetTester tester, String name) {
    final card = find.widgetWithText(PlaceCard, name);
    final heart = find.descendant(
      of: card,
      matching: find.byIcon(Icons.favorite),
    );
    return tester.widget<Icon>(heart).color;
  }

  testWidgets('tapping a heart likes only that place, again unlikes it', (
    tester,
  ) async {
    final client = MockClient((_) async => http.Response(places, 200));
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(placeService: PlaceService(client: client)),
      ),
    );
    await tester.pumpAndSettle();
    expect(heartColor(tester, 'Hoi An'), Colors.white);

    await tester.tap(find.byTooltip('Add to favorites').first);
    await tester.pumpAndSettle();
    expect(heartColor(tester, 'Hoi An'), Colors.redAccent);
    expect(heartColor(tester, 'Sai Gon'), Colors.white);

    await tester.tap(find.byTooltip('Remove from favorites'));
    await tester.pumpAndSettle();
    expect(heartColor(tester, 'Hoi An'), Colors.white);
  });
}
