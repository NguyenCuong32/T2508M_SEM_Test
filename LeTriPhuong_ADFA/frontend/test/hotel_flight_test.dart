import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel/pages/home_page.dart';
import 'package:tasc_travel/services/flight_service.dart';
import 'package:tasc_travel/services/hotel_service.dart';
import 'package:tasc_travel/services/place_service.dart';
import 'package:tasc_travel/utils/format.dart';

const hotels =
    '[{"id":1,"name":"Lantern Riverside","city":"Hoi An","stars":4,'
    '"pricePerNight":1200000}]';
const flights =
    '[{"id":1,"airline":"TASC Air","origin":"Ha Noi","destination":"Da Nang",'
    '"departureTime":"06:30","price":950000}]';

MockClient answering(String body, [int status = 200]) =>
    MockClient((_) async => http.Response(body, status));

void main() {
  test('formatVnd groups thousands', () {
    expect(formatVnd(950000), '950.000 ₫');
    expect(formatVnd(1200000), '1.200.000 ₫');
    expect(formatVnd(500), '500 ₫');
  });

  test('the services call their own endpoints', () async {
    final requested = <String>[];
    final client = MockClient((request) async {
      requested.add(request.url.path);
      return http.Response('[]', 200);
    });

    await HotelService(client: client, baseUrl: 'http://s').getAllHotel();
    await FlightService(client: client, baseUrl: 'http://s').getAllFlight();

    expect(requested, ['/api/hotels/getAllHotel', '/api/flights/getAllFlight']);
  });

  Future<void> pumpHome(WidgetTester tester, {int status = 200}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          placeService: PlaceService(client: answering('[]')),
          hotelService: HotelService(client: answering(hotels, status)),
          flightService: FlightService(client: answering(flights, status)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Hotels opens the hotel list and back returns home', (
    tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.byIcon(Icons.hotel));
    await tester.pumpAndSettle();

    expect(find.text('Lantern Riverside'), findsOneWidget);
    expect(find.text('1.200.000 ₫'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Hi Guy!'), findsOneWidget);
  });

  testWidgets('Flights opens the flight list', (tester) async {
    await pumpHome(tester);

    await tester.tap(find.byIcon(Icons.flight));
    await tester.pumpAndSettle();

    expect(find.text('Ha Noi → Da Nang'), findsOneWidget);
    expect(find.text('TASC Air · 06:30'), findsOneWidget);
    expect(find.text('950.000 ₫'), findsOneWidget);
  });

  testWidgets('a failed hotel request offers Retry', (tester) async {
    await pumpHome(tester, status: 500);

    await tester.tap(find.byIcon(Icons.hotel));
    await tester.pumpAndSettle();

    expect(find.text('Could not load hotels'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
