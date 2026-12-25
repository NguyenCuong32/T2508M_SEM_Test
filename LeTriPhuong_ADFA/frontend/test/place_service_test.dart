import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel/services/place_service.dart';

void main() {
  PlaceService serviceWith(MockClientHandler handler) =>
      PlaceService(client: MockClient(handler), baseUrl: 'http://server');

  test('getAllPlace calls the endpoint and resolves image URLs', () async {
    late Uri requested;
    final service = serviceWith((request) async {
      requested = request.url;
      return http.Response(
        '[{"id":1,"name":"Hoi An","rating":4.0,"imageUrl":"/images/a.png"}]',
        200,
      );
    });

    final places = await service.getAllPlace();

    expect(requested.toString(), 'http://server/api/places/getAllPlace');
    expect(places.single.name, 'Hoi An');
    expect(places.single.imageUrl, 'http://server/images/a.png');
  });

  test('getAllPlace throws when the server does not answer 200', () {
    final service = serviceWith((_) async => http.Response('boom', 500));

    expect(service.getAllPlace(), throwsException);
  });

  testWidgets('getAllPlace gives up after 10 seconds', (tester) async {
    final service = serviceWith((_) => Completer<http.Response>().future);
    Object? error;
    unawaited(
      service.getAllPlace().then<void>(
        (_) {},
        onError: (Object e) {
          error = e;
        },
      ),
    );

    await tester.pump(const Duration(seconds: 11));

    expect(error, isA<TimeoutException>());
  });
}
