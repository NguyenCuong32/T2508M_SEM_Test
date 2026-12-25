import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:final_adfd/controllers/booking_controller.dart';
import 'package:final_adfd/controllers/place_controller.dart';
import 'package:final_adfd/repositories/booking_repository.dart';
import 'package:final_adfd/repositories/place_repository.dart';
import 'package:final_adfd/ui/home_page.dart';

void main() {
  testWidgets('HomePage supports all tabs, detail dialog, booking flow, favorites, and search',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    const placeRepo = MockPlaceRepository(delay: Duration.zero);
    final placeController = PlaceController(placeRepo);
    final bookingController = BookingController(InMemoryBookingRepository());

    await mockNetworkImagesFor(() async {
      await tester.pumpWidget(
        MaterialApp(
          home: HomePage(
            controller: placeController,
            bookingController: bookingController,
          ),
        ),
      );

      // Home tab mockup verification
      expect(find.text('Hi Guy!'), findsOneWidget);
      expect(find.text('Where are you going next?'), findsOneWidget);
      expect(find.text('Hotels'), findsWidgets);
      expect(find.text('Flights'), findsWidgets);
      expect(find.text('All'), findsWidgets);
      expect(find.text('Popular Destinations'), findsOneWidget);

      await tester.pumpAndSettle();

      expect(find.byType(GridView), findsOneWidget);
      expect(find.text('Hoi An'), findsWidgets);
      expect(find.text('Sai Gon'), findsWidgets);

      // Toggle favorite on first card
      await tester.tap(find.byIcon(Icons.favorite_border).first);
      await tester.pump();
      expect(placeController.isFavorite('1'), true);

      // Open detail dialog -> Book Now -> Confirm Booking
      await tester.tap(find.text('Hoi An').first);
      await tester.pumpAndSettle();
      expect(find.text('Book Now'), findsOneWidget);
      await tester.tap(find.text('Book Now'));
      await tester.pumpAndSettle();

      expect(find.text('Confirm Booking'), findsOneWidget);
      await tester.tap(find.text('Confirm Booking'));
      await tester.pumpAndSettle();
      expect(bookingController.bookings.length, 1);

      // Switch to Search tab
      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Explore & Search'), findsOneWidget);
      expect(find.text('Top Rated'), findsOneWidget);

      // Switch to Bookings tab and verify booking + cancel + Favorites
      await tester.tap(find.byIcon(Icons.work_rounded));
      await tester.pumpAndSettle();
      expect(find.text('My Bookings'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);

      await tester.tap(find.text('Favorites'));
      await tester.pumpAndSettle();
      expect(find.text('Hoi An'), findsWidgets);

      await tester.tap(find.text('My Bookings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(bookingController.bookings, isEmpty);

      // Switch to Profile tab
      await tester.tap(find.byIcon(Icons.person_rounded));
      await tester.pumpAndSettle();
      expect(find.text('TASC Travel Member'), findsOneWidget);
      expect(find.text('Sync with Backend'), findsOneWidget);
    });
  });
}
