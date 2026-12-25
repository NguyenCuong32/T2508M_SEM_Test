import 'package:material_ui/material_ui.dart';

import 'screens/booking_page.dart';
import 'screens/home_page.dart';
import 'screens/profile_page.dart';
import 'screens/search_page.dart';
import 'services/place_service.dart';

void main() => runApp(const TascTravelApp());

class TascTravelApp extends StatefulWidget {
  const TascTravelApp({super.key});

  @override
  State<TascTravelApp> createState() => _TascTravelAppState();
}

class _TascTravelAppState extends State<TascTravelApp> {
  final _placeService = PlaceService();
  int _selectedTab = 0;
  String _bookingType = 'Hotels';

  @override
  void dispose() {
    _placeService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'TASC Travel',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF8F8FC),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7758D8)),
        ),
        home: Scaffold(
          body: SafeArea(
            bottom: false,
            child: IndexedStack(
              index: _selectedTab,
              children: [
                HomePage(
                  service: _placeService,
                  onBook: (type) => _openBooking(type),
                ),
                SearchPage(service: _placeService),
                BookingPage(
                  key: ValueKey(_bookingType),
                  service: _placeService,
                  initialType: _bookingType,
                ),
                const ProfilePage(),
              ],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedTab,
            onDestinationSelected: (index) =>
                setState(() => _selectedTab = index),
            destinations: const [
              NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home'),
              NavigationDestination(
                  icon: Icon(Icons.search_rounded), label: 'Search'),
              NavigationDestination(
                  icon: Icon(Icons.luggage_outlined), label: 'Booking'),
              NavigationDestination(
                  icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
            ],
          ),
        ),
      );

  void _openBooking(String type) {
    setState(() {
      _bookingType = type;
      _selectedTab = 2;
    });
  }
}
