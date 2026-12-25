import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasc_travel_app/pages/home_page.dart';
import 'package:tasc_travel_app/services/booking_service.dart';
import 'package:tasc_travel_app/services/place_service.dart';

void main() {
  final samplePlacesJson = jsonEncode([
    {
      'id': 1,
      'name': 'Hoi An',
      'imageUrl': 'https://example.com/hoi-an.jpg',
      'rating': 4.0,
      'category': 'Hotels',
      'favorite': true,
    },
    {
      'id': 2,
      'name': 'Sai Gon',
      'imageUrl': 'https://example.com/sai-gon.jpg',
      'rating': 4.5,
      'category': 'Hotels',
      'favorite': true,
    },
    {
      'id': 3,
      'name': 'Da Nang',
      'imageUrl': 'https://example.com/da-nang.jpg',
      'rating': 4.7,
      'category': 'Flights',
      'favorite': true,
      'airline': 'Vietnam Airlines',
      'flightCode': 'VN120',
      'departureAirport': 'SGN',
      'arrivalAirport': 'DAD',
      'departureTime': '08:30',
      'arrivalTime': '09:50',
      'flightDuration': '1h 20m',
      'seatClass': 'Economy',
      'availableSeats': 18,
      'baggageAllowance': '7kg xách tay + 23kg ký gửi',
      'hasWifi': true,
      'hasMeal': true,
      'priceVnd': 1450000,
    },
  ]);

  PlaceService buildMockPlaceService() {
    final mockClient = MockClient((request) async {
      return http.Response(
        samplePlacesJson,
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });
    return PlaceService(client: mockClient);
  }

  BookingService buildMockBookingService() {
    final savedBookings = <Map<String, dynamic>>[];
    final mockClient = MockClient((request) async {
      if (request.method == 'POST') {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final extraBaggage = body['extraBaggage'] == true;
        final booking = <String, dynamic>{
          'id': savedBookings.length + 1,
          'bookingCode': 'TASC-ABC123',
          'placeId': body['placeId'],
          'destinationName': 'Da Nang',
          'airline': 'Vietnam Airlines',
          'flightCode': 'VN120',
          'route': 'SGN → DAD',
          'departureTime': '08:30',
          'arrivalTime': '09:50',
          'flightDuration': '1h 20m',
          'seatNumber': body['seatNumber'],
          'seatClass': 'Economy',
          'baggageOption': extraBaggage
              ? '7kg xách tay + 23kg ký gửi (+15kg thêm)'
              : '7kg xách tay + 23kg ký gửi',
          'hasWifi': true,
          'hasMeal': true,
          'passengerName': body['passengerName'],
          'passengerEmail': body['passengerEmail'],
          'passengerPhone': body['passengerPhone'],
          'paymentMethod': body['paymentMethod'],
          'totalPriceVnd': 1450000 + (extraBaggage ? 250000 : 0),
          'status': 'PAID',
          'createdAt': '25/12/2026 08:45',
        };
        savedBookings.add(booking);
        return http.Response(
          jsonEncode(booking),
          201,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }

      return http.Response(
        jsonEncode(savedBookings),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });
    return BookingService(client: mockClient);
  }

  test('PlaceService.getAllPlace parses JSON response with flight fields',
      () async {
    final service = buildMockPlaceService();
    final places = await service.getAllPlace();

    expect(places.length, 3);
    expect(places[0].name, 'Hoi An');
    expect(places[0].rating, 4.0);
    expect(places[1].name, 'Sai Gon');
    expect(places[1].rating, 4.5);
    expect(places[2].isFlight, isTrue);
    expect(places[2].airline, 'Vietnam Airlines');
    expect(places[2].hasWifi, isTrue);
    expect(places[2].hasMeal, isTrue);
  });

  testWidgets('HomePage displays header and destinations from API', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          placeService: buildMockPlaceService(),
          bookingService: buildMockBookingService(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Where are you going next?'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('4.0'), findsOneWidget);
    expect(find.text('Sai Gon'), findsOneWidget);
    expect(find.text('4.5'), findsOneWidget);
  });

  testWidgets('HomePage search filters destinations', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          placeService: buildMockPlaceService(),
          bookingService: buildMockBookingService(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Hoi');
    await tester.pumpAndSettle();

    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Sai Gon'), findsNothing);
  });

  testWidgets('Flights tab shows detailed FlightCard and completes booking', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          placeService: buildMockPlaceService(),
          bookingService: buildMockBookingService(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Switch to Flights category.
    await tester.tap(find.text('Flights'));
    await tester.pumpAndSettle();

    expect(find.text('Available Flights'), findsOneWidget);
    expect(find.text('Vietnam Airlines'), findsOneWidget);
    expect(find.text('Economy • Còn 18 ghế'), findsOneWidget);
    expect(find.text('7kg xách tay + 23kg ký gửi'), findsOneWidget);
    expect(find.text('Có Wifi'), findsOneWidget);
    expect(find.text('Có đồ ăn'), findsOneWidget);
    expect(find.text('Đặt vé'), findsOneWidget);

    // Open booking flow.
    await tester.tap(find.text('Đặt vé'));
    await tester.pumpAndSettle();

    expect(find.text('Đặt vé máy bay'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Họ và tên'),
      'Nguyen Van A',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email nhận vé'),
      'nguyenvana@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Số điện thoại'),
      '0912345678',
    );

    await tester.tap(find.text('Tiếp tục thanh toán'));
    await tester.pumpAndSettle();

    // Complete virtual payment.
    expect(find.text('Thanh toán ảo'), findsOneWidget);
    await tester.tap(find.text('Thanh toán ngay'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Thanh toán thành công!'), findsOneWidget);
    expect(find.text('TASC-ABC123'), findsOneWidget);
    expect(find.text('ĐÃ THANH TOÁN'), findsOneWidget);
  });
}
