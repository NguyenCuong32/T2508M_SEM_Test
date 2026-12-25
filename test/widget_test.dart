import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel_app/main.dart';

void main() {
  testWidgets('HomePage renders header and Popular Destinations', (WidgetTester tester) async {
    await tester.pumpWidget(const TascTravelApp());

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
  });
}
