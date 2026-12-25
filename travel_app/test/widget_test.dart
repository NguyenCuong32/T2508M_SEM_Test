import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_app/screens/home_page.dart';
import 'package:travel_app/models/place.dart';

void main() {
  testWidgets('Browse, search, filter and save places', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 820));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          load: () async => const [
            Place(1, 'Hoi An', 'hoian.jpg', 4, true),
            Place(2, 'Sai Gon', 'saigon.jpg', 4.5, false),
            Place(3, 'Da Nang', 'danang.jpg', 4.6, true),
            Place(4, 'Sa Pa', 'sapa.jpg', 4.8, true),
            Place(5, 'Ha Noi', 'hanoi.jpg', 4.5, false),
            Place(6, 'Da Lat', 'dalat.jpg', 4.7, false),
            Place(7, 'Ha Long', 'halong.jpg', 4.9, false),
            Place(8, 'Phu Quoc', 'phuquoc.jpg', 4.8, false),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Hoi An'), findsOneWidget);
    for (final label in [
      'Hi Guy!',
      'Where are you going next?',
      'Hotels',
      'Flights',
      'All',
      'Popular Destinations',
      'HOME',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    await tester.drag(find.byType(GridView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Phu Quoc').hitTestable(), findsOneWidget);
    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Beach'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beach'));
    await tester.pumpAndSettle();
    expect(find.text('Sai Gon'), findsNothing);
    await tester.tap(find.byTooltip('Save Phu Quoc'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Saved'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'phu');
    await tester.pumpAndSettle();
    expect(find.text('Phu Quoc'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove Phu Quoc'));
    await tester.pumpAndSettle();
    expect(find.text('No destinations found'), findsOneWidget);
  });
  testWidgets('Retry failed request', (tester) async {
    var attempts = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          load: () async {
            if (attempts++ == 0) throw Exception();
            return [];
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('No destinations found'), findsOneWidget);
  });
  testWidgets('Open both lists, sort by price and return home', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 760));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(home: HomePage(load: () async => [])));
    await tester.pumpAndSettle();
    for (final (label, first, cheapest) in [
      ('Hotels', 'Lantern House', 'Pine Hill Lodge'),
      ('Flights', '07:15', '09:30'),
    ]) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(Card).first,
          matching: find.text(first),
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Lowest price'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(Card).first,
          matching: find.text(cheapest),
        ),
        findsOneWidget,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Popular Destinations'), findsOneWidget);
    }
  });
}
