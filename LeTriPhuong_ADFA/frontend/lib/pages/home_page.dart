import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/place.dart';
import '../services/flight_service.dart';
import '../services/hotel_service.dart';
import '../services/place_service.dart';
import '../utils/search.dart';
import '../widgets/async_list_view.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/category_item.dart';
import '../widgets/home_header.dart';
import '../widgets/place_card.dart';
import '../widgets/search_box.dart';
import 'flights_page.dart';
import 'hotels_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.placeService,
    this.hotelService,
    this.flightService,
  });

  final PlaceService? placeService;
  final HotelService? hotelService;
  final FlightService? flightService;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PlaceService _placeService = widget.placeService ?? PlaceService();
  late final HotelService _hotelService = widget.hotelService ?? HotelService();
  late final FlightService _flightService =
      widget.flightService ?? FlightService();

  /// Ids of the liked places. Kept until the app is closed.
  final Set<int> _favoriteIds = {};

  void _toggleFavorite(int placeId) {
    setState(() {
      if (!_favoriteIds.remove(placeId)) {
        _favoriteIds.add(placeId);
      }
    });
  }

  final TextEditingController _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Filter the destinations again on every keystroke.
    _search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7FB),
        // The keyboard covers the grid instead of squeezing the fixed parts.
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: const BottomNav(),
        body: Column(
          children: [
            Stack(
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: SearchBox.height / 2),
                  child: HomeHeader(),
                ),
                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 0,
                  child: SearchBox(controller: _search),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _Categories(
              onHotels: () => _open(HotelsPage(hotelService: _hotelService)),
              onFlights: () =>
                  _open(FlightsPage(flightService: _flightService)),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Popular Destinations',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(child: _buildDestinations()),
          ],
        ),
      ),
    );
  }

  Widget _buildDestinations() {
    return AsyncListView<Place>(
      load: _placeService.getAllPlace,
      errorMessage: 'Could not load destinations',
      emptyMessage: 'No destinations yet',
      builder: _buildGrid,
    );
  }

  Widget _buildGrid(List<Place> places) {
    final matches = [
      for (final place in places)
        if (matchesSearch(place.name, _search.text)) place,
    ];
    if (matches.isEmpty) {
      return const Align(
        alignment: Alignment.topCenter,
        child: Text('No destinations match'),
      );
    }

    // Extra space so the last cards can be scrolled above the keyboard.
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 16 + keyboardHeight),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final place = matches[index];
        return PlaceCard(
          place: place,
          isFavorite: _favoriteIds.contains(place.id),
          onFavoriteTap: () => _toggleFavorite(place.id),
        );
      },
    );
  }
}

class _Categories extends StatelessWidget {
  const _Categories({required this.onHotels, required this.onFlights});

  final VoidCallback onHotels;
  final VoidCallback onFlights;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: CategoryItem(
              label: 'Hotels',
              icon: Icons.hotel,
              background: Color(0xFFFEDDCB),
              foreground: const Color(0xFFE07B45),
              onTap: onHotels,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: CategoryItem(
              label: 'Flights',
              icon: Icons.flight,
              background: Color(0xFFF9CFD4),
              foreground: const Color(0xFFD95A6B),
              onTap: onFlights,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: CategoryItem(
              label: 'All',
              icon: Icons.apps,
              background: Color(0xFFC6EBE5),
              foreground: Color(0xFF2E9C8A),
            ),
          ),
        ],
      ),
    );
  }
}
