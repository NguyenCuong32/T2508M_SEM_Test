import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/place.dart';
import '../services/api_service.dart';
import '../widgets/place_card.dart';

import '../widgets/travel_header.dart';
import '../widgets/travel_navigation.dart';

import 'offers_page.dart';
import 'booking_page.dart';

const ink = Color(0xff211c37);

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.load = ApiService.getAllPlace});
  final Future<List<Place>> Function() load;
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Place>> data = widget.load();
  final search = TextEditingController();
  final favorites = <int, bool>{};
  String category = 'All';
  int tab = 0;
  bool get savedOnly => tab == 2;
  final focus = FocusNode();
  bool saved(Place p) => favorites[p.id] ?? p.favorite;

  @override
  void dispose() {
    focus.dispose();
    search.dispose();
    super.dispose();
  }

  Future<void> credits() async {
    final text = await rootBundle.loadString('assets/credits.txt');
    if (!mounted) return;
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: SelectableText('Photos • Wikimedia Commons\n\n$text'),
        ),
      ),
    );
  }

  Widget filters() => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        for (final item in {
          'All': Icons.grid_view_rounded,
          'City': Icons.location_city_rounded,
          'Nature': Icons.landscape_rounded,
          'Beach': Icons.beach_access_rounded,
        }.entries)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: TextButton.icon(
              onPressed: () => setState(() => category = item.key),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                backgroundColor: category == item.key
                    ? const Color(0xff6356c8)
                    : const Color(0xfff3f1fb),
                foregroundColor: category == item.key
                    ? Colors.white
                    : const Color(0xff51496b),
              ),
              icon: Icon(item.value, size: 18),
              label: Text(item.key),
            ),
          ),
      ],
    ),
  );

  void navigate(int i) {
    focus.unfocus();
    if (i == 3) {
      credits();
      return;
    }
    setState(() {
      tab = i;
      category = 'All';
      search.clear();
    });
    if (i == 1) focus.requestFocus();
  }

  Future<void> chooseBooking(Place place) async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                place.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: ink,
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xfff9dfe0),
                  child: Icon(Icons.flight_takeoff, color: Color(0xffb73952)),
                ),
                title: const Text('Book a flight'),
                subtitle: Text('${place.flights.length} one-way options'),
                trailing: const Icon(Icons.chevron_right),
                enabled: place.flights.isNotEmpty,
                onTap: () => Navigator.pop(sheet, 'flight'),
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xffeee9ff),
                  child: Icon(Icons.hotel_outlined, color: Color(0xff6455c9)),
                ),
                title: const Text('Book a room'),
                subtitle: Text('${place.hotels.length} hotels'),
                trailing: const Icon(Icons.chevron_right),
                enabled: place.hotels.isNotEmpty,
                onTap: () => Navigator.pop(sheet, 'hotel'),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || choice == null) return;
    if (choice == 'hotel') {
      BookingPage.open(context, place.hotels);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => OffersPage(
          hotels: false,
          stays: const [],
          flights: place.flights,
          destination: place.name,
        ),
      ),
    );
  }

  Future<void> selectCategory(String label) async {
    if (label == 'All') {
      navigate(0);
      return;
    }
    focus.unfocus();
    final List<Place> places;
    try {
      places = await data;
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please reload destinations first.')),
        );
      }
      return;
    }
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OffersPage(
          hotels: label == 'Hotels',
          flights: places.expand((p) => p.flights).toList()
            ..sort((a, b) => a.id.compareTo(b.id)),
          stays: places.expand((p) => p.hotels).toList()
            ..sort((a, b) => a.id.compareTo(b.id)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xfffafafa),
    resizeToAvoidBottomInset: false,
    bottomNavigationBar: TravelNavigation(index: tab, select: navigate),
    body: GestureDetector(
      onTap: focus.unfocus,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            if (MediaQuery.sizeOf(context).height > 520)
              TravelHeader(
                search: search,
                focus: focus,
                refresh: () => setState(() {}),
              )
            else
              TextField(
                controller: search,
                focusNode: focus,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Search your destination',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            if (tab == 1)
              filters()
            else if (MediaQuery.sizeOf(context).height > 520 && !savedOnly)
              TravelCategories(onSelect: selectCategory),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  savedOnly ? 'Saved Destinations' : 'Popular Destinations',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: ink,
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<Place>>(
                future: data,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Could not load destinations.'),
                          TextButton(
                            onPressed: () => setState(() {
                              data = widget.load();
                            }),
                            child: const Text('Try again'),
                          ),
                        ],
                      ),
                    );
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final places = snapshot.data!
                      .where(
                        (p) =>
                            (!savedOnly || saved(p)) &&
                            (category == 'All' || p.category == category) &&
                            p.name.toLowerCase().contains(
                              search.text.trim().toLowerCase(),
                            ),
                      )
                      .toList();
                  if (places.isEmpty) {
                    return const Center(child: Text('No destinations found'));
                  }
                  return GridView.builder(
                    key: ValueKey((savedOnly, category, search.text)),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.fromLTRB(
                      24,
                      0,
                      24,
                      20 + MediaQuery.viewInsetsOf(context).bottom,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: .98,
                        ),
                    itemCount: places.length,
                    itemBuilder: (_, i) {
                      final p = places[i];
                      return GestureDetector(
                        onTap: () {
                          focus.unfocus();
                          chooseBooking(p);
                        },
                        child: PlaceCard(
                          place: p,
                          saved: saved(p),
                          onSave: () =>
                              setState(() => favorites[p.id] = !saved(p)),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
