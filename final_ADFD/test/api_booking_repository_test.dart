import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:final_adfd/core/config/api_config.dart';
import 'package:final_adfd/core/exceptions/place_api_exception.dart';
import 'package:final_adfd/models/create_booking_request.dart';
import 'package:final_adfd/repositories/api_booking_repository.dart';

void main() {
  const testConfig = ApiConfig(baseUrl: 'http://localhost:8080');

  test('ApiBookingRepository handles GET, POST, and DELETE cleanly', () async {
    final mockClient = MockClient((request) async {
      if (request.method == 'GET' && request.url.path == '/api/bookings') {
        return http.Response(
          json.encode([
            {
              'id': 'b1',
              'placeId': '1',
              'placeName': 'Hoi An',
              'placeImageUrl': 'https://example.com/hoian.jpg',
              'guestName': 'Alice',
              'checkInDate': '2027-01-15',
              'guests': 2,
              'totalPrice': 240.0,
              'createdAt': '2026-12-25T00:00:00Z',
            },
          ]),
          200,
        );
      }
      if (request.method == 'POST' && request.url.path == '/api/bookings') {
        final body = json.decode(request.body) as Map<String, dynamic>;
        expect(body['placeId'], '1');
        expect(body['guestName'], 'Alice');
        return http.Response(
          json.encode({
            'id': 'b2',
            'placeId': '1',
            'placeName': 'Hoi An',
            'placeImageUrl': 'https://example.com/hoian.jpg',
            'guestName': 'Alice',
            'checkInDate': '2027-01-15',
            'guests': 2,
            'totalPrice': 240.0,
            'createdAt': '2026-12-25T00:00:00Z',
          }),
          201,
        );
      }
      if (request.method == 'DELETE' && request.url.path == '/api/bookings/b2') {
        return http.Response('', 204);
      }
      return http.Response('Not found', 404);
    });

    final repo = ApiBookingRepository(config: testConfig, httpClient: mockClient);

    final initial = await repo.getBookings();
    expect(initial.single.id, 'b1');

    final created = await repo.createBooking(
      const CreateBookingRequest(
        placeId: '1',
        guestName: 'Alice',
        checkInDate: '2027-01-15',
        guests: 2,
      ),
    );
    expect(created.id, 'b2');
    expect(created.totalPrice, 240.0);

    await repo.cancelBooking('b2');
  });

  test('ApiBookingRepository throws PlaceApiException on server failure', () async {
    final mockClient = MockClient((_) async => http.Response('Error', 500));
    final repo = ApiBookingRepository(config: testConfig, httpClient: mockClient);

    expect(
      () => repo.getBookings(),
      throwsA(isA<PlaceApiException>().having((e) => e.statusCode, 'statusCode', 500)),
    );
  });
}
