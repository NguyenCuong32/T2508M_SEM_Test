import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../controllers/booking_controller.dart';
import '../controllers/place_controller.dart';
import '../core/config/api_config.dart';
import '../core/constants/app_colors.dart';
import '../models/category_item.dart';
import '../models/place.dart';
import '../repositories/in_memory_booking_repository.dart';
import 'widgets/booking_form_dialog.dart';
import 'widgets/bookings_tab.dart';
import 'widgets/category_selector.dart';
import 'widgets/home_bottom_nav.dart';
import 'widgets/home_header.dart';
import 'widgets/place_detail_dialog.dart';
import 'widgets/popular_destinations_grid.dart';
import 'widgets/profile_tab.dart';
import 'widgets/search_tab.dart';

// Task 1: Create home_page with all interactive tabs wired to backend APIs
class HomePage extends StatefulWidget {
  final PlaceController controller;
  final BookingController? bookingController;
  final ApiConfig? apiConfig;
  final ValueListenable<bool>? isUsingFallbackApi;

  const HomePage({
    super.key,
    required this.controller,
    this.bookingController,
    this.apiConfig,
    this.isUsingFallbackApi,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedTabIndex = 0;
  late final BookingController _bookingController;
  late final ApiConfig _apiConfig;
  late final ValueListenable<bool> _fallbackStatus;
  bool _ownsBookingController = false;
  ValueNotifier<bool>? _ownedFallbackNotifier;

  static const List<CategoryItem> _categories = [
    CategoryItem(
      label: 'Hotels',
      icon: Icons.apartment_rounded,
      backgroundColor: AppColors.hotelsBg,
      iconColor: AppColors.hotelsIcon,
    ),
    CategoryItem(
      label: 'Flights',
      icon: Icons.flight_rounded,
      backgroundColor: AppColors.flightsBg,
      iconColor: AppColors.flightsIcon,
    ),
    CategoryItem(
      label: 'All',
      icon: Icons.explore_rounded,
      backgroundColor: AppColors.allBg,
      iconColor: AppColors.allIcon,
    ),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.bookingController != null) {
      _bookingController = widget.bookingController!;
    } else {
      _bookingController = BookingController(InMemoryBookingRepository());
      _ownsBookingController = true;
    }

    _apiConfig = widget.apiConfig ?? ApiConfig.defaultConfig();

    if (widget.isUsingFallbackApi != null) {
      _fallbackStatus = widget.isUsingFallbackApi!;
    } else {
      _ownedFallbackNotifier = ValueNotifier<bool>(false);
      _fallbackStatus = _ownedFallbackNotifier!;
    }

    widget.controller.fetchPlaces();
    _bookingController.fetchBookings();
  }

  @override
  void dispose() {
    if (_ownsBookingController) {
      _bookingController.dispose();
    }
    _ownedFallbackNotifier?.dispose();
    super.dispose();
  }

  void _openPlaceDetails(Place place) {
    PlaceDetailDialog.show(
      context,
      place: place,
      isFavorite: widget.controller.isFavorite(place.id),
      onFavoriteToggle: () => widget.controller.toggleFavorite(place.id),
      onBookPressed: () => _openBookingForm(place),
    );
  }

  Future<void> _openBookingForm(Place place) async {
    final request = await BookingFormDialog.show(context, place);
    if (request == null || !mounted) return;

    final created = await _bookingController.createBooking(request);
    if (!mounted) return;

    if (created != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Booked ${created.placeName} (\$${created.totalPrice.toStringAsFixed(0)})!',
          ),
          action: SnackBarAction(
            label: 'View',
            onPressed: () => setState(() => _selectedTabIndex = 2),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _bookingController.errorMessage ?? 'Could not create booking.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: HomeBottomNav(
        selectedIndex: _selectedTabIndex,
        onTabSelected: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
      ),
      body: IndexedStack(
        index: _selectedTabIndex,
        children: [
          _buildHomeTab(),
          SearchTab(
            controller: widget.controller,
            onPlaceTapped: _openPlaceDetails,
          ),
          BookingsTab(
            placeController: widget.controller,
            bookingController: _bookingController,
            onPlaceTapped: _openPlaceDetails,
            onExplorePressed: () => setState(() => _selectedTabIndex = 0),
          ),
          ProfileTab(
            placeController: widget.controller,
            bookingController: _bookingController,
            apiConfig: _apiConfig,
            isUsingFallbackApi: _fallbackStatus,
            onOpenSearch: () => setState(() => _selectedTabIndex = 1),
            onOpenBookings: () => setState(() => _selectedTabIndex = 2),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListenableBuilder(
          listenable: widget.controller,
          builder: (context, _) => HomeHeader(
            searchQuery: widget.controller.searchQuery,
            onSearchChanged: widget.controller.updateSearchQuery,
          ),
        ),
        const SizedBox(height: 36),
        ListenableBuilder(
          listenable: widget.controller,
          builder: (context, _) => CategorySelector(
            categories: _categories,
            selectedCategory: widget.controller.selectedCategory,
            onCategorySelected: widget.controller.selectCategory,
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 18, 20, 10),
          child: Text(
            'Popular Destinations',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        // Scrollable area for Popular Destinations
        Expanded(
          child: ListenableBuilder(
            listenable: widget.controller,
            builder: (context, _) => PopularDestinationsGrid(
              places: widget.controller.filteredPlaces,
              isLoading: widget.controller.isLoading,
              errorMessage: widget.controller.errorMessage,
              isFavorite: widget.controller.isFavorite,
              onPlaceTapped: _openPlaceDetails,
              onFavoriteToggle: widget.controller.toggleFavorite,
              onRefresh: widget.controller.fetchPlaces,
            ),
          ),
        ),
      ],
    );
  }
}
