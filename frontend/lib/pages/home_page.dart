import 'package:flutter/material.dart';

import '../models/place.dart';
import '../services/place_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PlaceService _placeService = PlaceService();
  final TextEditingController _searchController = TextEditingController();
  late final Future<List<Place>> _placesFuture;
  int _selectedCategory = 2;
  int _selectedTab = 0;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _placesFuture = _placeService.getAllPlaces();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.trim().toLowerCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            _buildCategories(),
            const Padding(
              padding: EdgeInsets.fromLTRB(22, 15, 22, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Popular Destinations',
                  style: TextStyle(
                    color: Color(0xFF29263B),
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Expanded(child: _buildPlacesGrid()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) => setState(() => _selectedTab = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF725CE4),
        unselectedItemColor: const Color(0xFFB5B2C2),
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'HOME'),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.luggage_rounded),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 214,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 184,
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(25, 27, 24, 0),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF8668EA), Color(0xFF604CD0)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(38),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi Guy!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Where are you going next?',
                  style: TextStyle(color: Color(0xFFE7E1FF), fontSize: 12),
                ),
              ],
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Material(
              elevation: 7,
              shadowColor: const Color(0x22000000),
              borderRadius: BorderRadius.circular(13),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search your destination',
                  hintStyle: const TextStyle(
                    color: Color(0xFFAAA7B7),
                    fontSize: 12,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF725CE4),
                  ),
                  suffixIcon: _searchQuery.isEmpty
                      ? null
                      : IconButton(
                          onPressed: _searchController.clear,
                          icon: const Icon(Icons.close_rounded),
                        ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    const categories = [
      _CategoryData(
        label: 'Hotels',
        icon: Icons.hotel_rounded,
        color: Color(0xFFFFE8DB),
        iconColor: Color(0xFFF3A36F),
      ),
      _CategoryData(
        label: 'Flights',
        icon: Icons.flight_rounded,
        color: Color(0xFFFFE4E7),
        iconColor: Color(0xFFE88895),
      ),
      _CategoryData(
        label: 'All',
        icon: Icons.explore_rounded,
        color: Color(0xFFDDF5F1),
        iconColor: Color(0xFF54C9B7),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 0),
      child: Row(
        children: List.generate(categories.length, (index) {
          final category = categories[index];
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: index == categories.length - 1 ? 0 : 12,
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(13),
                onTap: () => setState(() => _selectedCategory = index),
                child: Container(
                  height: 70,
                  decoration: BoxDecoration(
                    color: category.color,
                    borderRadius: BorderRadius.circular(13),
                    border: _selectedCategory == index
                        ? Border.all(color: category.iconColor, width: 1.2)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(category.icon, color: category.iconColor, size: 21),
                      const SizedBox(height: 5),
                      Text(
                        category.label,
                        style: const TextStyle(
                          color: Color(0xFF676477),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPlacesGrid() {
    return FutureBuilder<List<Place>>(
      future: _placesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF725CE4)),
          );
        }
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.cloud_off_rounded,
                    color: Color(0xFF9A96A8),
                    size: 34,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Could not load destinations.\n${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFF777386)),
                  ),
                ],
              ),
            ),
          );
        }

        final places = (snapshot.data ?? const <Place>[])
            .where((place) => place.name.toLowerCase().contains(_searchQuery))
            .toList(growable: false);

        if (places.isEmpty) {
          return const Center(
            child: Text(
              'No destinations found.',
              style: TextStyle(color: Color(0xFF777386)),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          itemCount: places.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 13,
            mainAxisSpacing: 13,
            childAspectRatio: 0.82,
          ),
          itemBuilder: (context, index) => _PlaceCard(place: places[index]),
        );
      },
    );
  }
}

class _CategoryData {
  const _CategoryData({
    required this.label,
    required this.icon,
    required this.color,
    required this.iconColor,
  });

  final String label;
  final IconData icon;
  final Color color;
  final Color iconColor;
}

class _PlaceCard extends StatelessWidget {
  const _PlaceCard({required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            place.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: const Color(0xFFE2DFEB),
              child: const Icon(
                Icons.landscape_rounded,
                color: Color(0xFF9B96AD),
                size: 42,
              ),
            ),
            loadingBuilder: (context, child, progress) {
              if (progress == null) {
                return child;
              }
              return Container(
                color: const Color(0xFFECEAF2),
                alignment: Alignment.center,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFF725CE4),
                ),
              );
            },
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x33000000),
                  Colors.transparent,
                  Color(0xB9000000),
                ],
                stops: [0, 0.42, 1],
              ),
            ),
          ),
          const Positioned(
            top: 9,
            right: 9,
            child: Icon(Icons.favorite_rounded, color: Colors.red, size: 21),
          ),
          Positioned(
            left: 11,
            right: 8,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    shadows: [Shadow(color: Colors.black54, blurRadius: 5)],
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(235, 255, 255, 255),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xFFFFB52E),
                        size: 14,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        place.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Color(0xFF403D4B),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
