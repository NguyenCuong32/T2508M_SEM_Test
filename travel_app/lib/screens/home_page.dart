import 'package:flutter/material.dart';

import '../models/place.dart';
import '../services/place_service.dart';
import '../widgets/destination_card.dart';
import '../widgets/category_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const Color primaryColor = Color(0xFF7256D9);

  List<Place> places = [];
  final Set<int> favorites = {};

  bool isLoading = true;
  String? errorMessage;

  int selectedCategory = 2;
  int selectedBottomNav = 0;

  @override
  void initState() {
    super.initState();
    getAllPlace();
  }

  // Get all places from API
  Future<void> getAllPlace() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await PlaceService.getAllPlace();

      if (!mounted) return;

      setState(() {
        places = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  List<Place> get popularPlaces {
    return places.where((place) {
      return place.isPopular;
    }).toList();
  }

  void toggleFavorite(int id) {
    setState(() {
      if (favorites.contains(id)) {
        favorites.remove(id);
      } else {
        favorites.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final crossAxisCount = screenWidth >= 700 ? 3 : 2;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FC),

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: getAllPlace,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // HEADER
                      buildHeader(),

                      const SizedBox(height: 22),

                      // CATEGORIES
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            CategoryItem(
                              icon: Icons.hotel,
                              title: 'Hotels',
                              color: Colors.deepOrange,
                              selected: selectedCategory == 0,
                              onTap: () {
                                setState(() {
                                  selectedCategory = 0;
                                });
                              },
                            ),

                            CategoryItem(
                              icon: Icons.flight,
                              title: 'Flights',
                              color: Colors.pink,
                              selected: selectedCategory == 1,
                              onTap: () {
                                setState(() {
                                  selectedCategory = 1;
                                });
                              },
                            ),

                            CategoryItem(
                              icon: Icons.explore,
                              title: 'All',
                              color: Colors.teal,
                              selected: selectedCategory == 2,
                              onTap: () {
                                setState(() {
                                  selectedCategory = 2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // POPULAR DESTINATIONS
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Popular Destinations',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF29263A),
                              ),
                            ),

                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'See all',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      // API DATA
                      buildDestinationGrid(crossAxisCount),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),

            // BOTTOM NAVIGATION
            buildBottomNavigation(),
          ],
        ),
      ),
    );
  }

  // Header
  Widget buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF8065E8),
            Color(0xFF6045C7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hi Guy!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 9),

          const Text(
            'Where are you going next?',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 25),

          // Search box
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.search,
                  color: primaryColor,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search your destination',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Destination grid
  Widget buildDestinationGrid(int crossAxisCount) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.all(50),
        child: Center(
          child: CircularProgressIndicator(
            color: primaryColor,
          ),
        ),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Icon(
                Icons.cloud_off,
                size: 45,
                color: Colors.grey,
              ),
              const SizedBox(height: 10),
              Text(
                errorMessage!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: getAllPlace,
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }

    final data = popularPlaces;

    if (data.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Text('No popular destinations found.'),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: data.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.90,
        ),
        itemBuilder: (context, index) {
          final place = data[index];

          return DestinationCard(
            place: place,
            isFavorite: favorites.contains(place.id),
            onFavorite: () => toggleFavorite(place.id),
          );
        },
      ),
    );
  }

  // Bottom navigation
  Widget buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: selectedBottomNav,
        onTap: (index) {
          setState(() {
            selectedBottomNav = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'HOME',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'SEARCH',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'BOOKING',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'PROFILE',
          ),
        ],
      ),
    );
  }
}