import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_app/screens/home_page.dart';
import 'package:travel_app/models/place.dart';

import 'package:travel_app/models/travel_offer.dart';
import 'package:travel_app/screens/booking_page.dart';

import 'package:travel_app/screens/flight_booking_page.dart';

const flights = [
  Flight(1, 'TV101', 'Hoi An', 'Ha Noi', 'Da Nang', '07:15', '08:35', 1090000),
  Flight(2, 'TV102', 'Hoi An', 'Sai Gon', 'Da Nang', '09:30', '10:50', 790000),
];
const offers = [
  Hotel(
    1,
    'Lantern House',
    'Hoi An',
    'hoian.jpg',
    'Garden double',
    4.8,
    950000,
  ),
  Hotel(
    2,
    'Pine Hill Lodge',
    'Da Lat',
    'dalat.jpg',
    'Standard double',
    4.5,
    720000,
  ),
];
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
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          load: () async => const [
            Place(1, "Hoi An", "hoian.jpg", 4, true, offers, flights),
          ],
        ),
      ),
    );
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
  testWidgets('Destination opens booking but heart only toggles saved status', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          load: () async => const [
            Place(1, 'Hoi An', 'hoian.jpg', 4, true, offers, flights),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove Hoi An'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Save Hoi An'), findsOneWidget);
    await tester.ensureVisible(find.text('Hoi An'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hoi An'));
    await tester.pumpAndSettle();
    expect(find.text('Book a flight'), findsOneWidget);
    await tester.tap(find.text('Book a room'));
    await tester.pumpAndSettle();
    expect(find.byType(BookingPage), findsOneWidget);
    expect(find.text('Lantern House'), findsOneWidget);
  });
  testWidgets('Room count, price, confirmation and safe retry', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 760));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final calls = <Map<String, dynamic>>[];
    await tester.pumpWidget(
      MaterialApp(
        home: BookingPage(
          hotels: offers,
          submit: (body) async {
            calls.add(body);
            if (calls.length == 1) throw Exception('offline');
            return 17;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pine Hill Lodge'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Add guest'));
    await tester.tap(find.byTooltip('Add guest'));
    await tester.pumpAndSettle();
    for (int i = 0; i < 2; i++) {
      await tester.ensureVisible(find.text('Confirm booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirm booking'));
      await tester.pumpAndSettle();
    }
    expect(calls[0]['requestId'], calls[1]['requestId']);
    expect(calls.last['guests'], 3);
    expect(calls.last['total'], 1440000);
    expect(find.text('Demo booking #17 saved'), findsOneWidget);
  });
  testWidgets(
    'Destination opens available flights and shows the arrival city',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 840));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          home: HomePage(
            load: () async => const [
              Place(1, 'Hoi An', 'hoian.jpg', 4, true, offers, flights),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      for (final text in ['Hoi An', 'Book a flight', '07:15']) {
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }
      expect(find.byType(FlightBookingPage), findsOneWidget);
      expect(
        find.textContaining('This flight ends in Da Nang'),
        findsOneWidget,
      );
    },
  );
  testWidgets('Flight updates fare and only confirms after submit', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 760));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final calls = <Map<String, dynamic>>[];
    await tester.pumpWidget(
      MaterialApp(
        home: FlightBookingPage(
          flight: flights.first,
          submit: (body) async {
            calls.add(body);
            return 91;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add passenger'));
    await tester.pumpAndSettle();
    expect(find.text('2.180.000 ₫'), findsOneWidget);
    expect(calls, isEmpty);
    await tester.ensureVisible(find.text('Confirm flight'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm flight'));
    await tester.pumpAndSettle();
    expect(calls.single['passengers'], 2);
    expect(calls.single['total'], 2180000);
    expect(find.text('Demo ticket #91 saved'), findsOneWidget);
  });
}
