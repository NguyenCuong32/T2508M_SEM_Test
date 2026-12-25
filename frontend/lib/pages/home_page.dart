import 'package:material_ui/material_ui.dart';

import '../core/utils/currency_formatter.dart';
import '../models/booking.dart';
import '../models/place.dart';
import '../services/booking_service.dart';
import '../services/place_service.dart';
import '../widgets/category_bar.dart';
import '../widgets/flight_card.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_header.dart';
import '../widgets/place_card.dart';
import 'flight_booking_page.dart';

/// Main travel home screen featuring a fixed purple header, quick categories,
/// a scrollable Popular Destinations grid / FlightCard list loaded from
/// `getAllPlace`, and a Bookings history tab.
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.placeService,
    this.bookingService,
  });

  final PlaceService? placeService;
  final BookingService? bookingService;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PlaceService _placeService;
  late final BookingService _bookingService;
  final TextEditingController _searchController = TextEditingController();

  List<Place> _allPlaces = const [];
  bool _isLoading = true;
  String? _errorMessage;

  List<Booking> _bookings = const [];
  bool _isLoadingBookings = false;
  String? _bookingsError;

  String _searchQuery = '';
  String _selectedCategory = 'All';
  int _currentNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _placeService = widget.placeService ?? PlaceService();
    _bookingService = widget.bookingService ?? BookingService();
    _loadPlaces();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPlaces() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final places = await _placeService.getAllPlace();
      if (!mounted) {
        return;
      }
      setState(() {
        _allPlaces = places;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage =
            'Could not load destinations. Please make sure the backend is running.\n$error';
        _isLoading = false;
      });
    }
  }

  Future<void> _loadBookings() async {
    setState(() {
      _isLoadingBookings = true;
      _bookingsError = null;
    });

    try {
      final bookings = await _bookingService.getAllBookings();
      if (!mounted) {
        return;
      }
      setState(() {
        _bookings = bookings;
        _isLoadingBookings = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _bookingsError =
            'Không thể tải danh sách vé đã đặt. Vui lòng kiểm tra backend.\n$error';
        _isLoadingBookings = false;
      });
    }
  }

  List<Place> get _filteredPlaces {
    final query = _searchQuery.trim().toLowerCase();
    return _allPlaces.where((place) {
      final matchesCategory =
          _selectedCategory == 'All' || place.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          place.name.toLowerCase().contains(query) ||
          (place.airline?.toLowerCase().contains(query) ?? false) ||
          (place.flightCode?.toLowerCase().contains(query) ?? false);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _toggleFavorite(int placeId) {
    setState(() {
      _allPlaces = _allPlaces.map((place) {
        if (place.id == placeId) {
          return place.copyWith(isFavorite: !place.isFavorite);
        }
        return place;
      }).toList();
    });
  }

  void _onClearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
    });
  }

  Future<void> _openFlightBooking(Place flight) async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => FlightBookingPage(
          place: flight,
          bookingService: _bookingService,
        ),
      ),
    );

    if (!mounted || result == null) {
      return;
    }

    await _loadPlaces();
    await _loadBookings();
    if (!mounted) {
      return;
    }

    if (result == 'view_bookings') {
      setState(() {
        _currentNavIndex = 2;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      bottomNavigationBar: HomeBottomNav(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
          if (index == 2) {
            _loadBookings();
          }
        },
      ),
      body: _currentNavIndex == 2 ? _buildBookingsTab() : _buildHomeTab(),
    );
  }

  Widget _buildHomeTab() {
    final isFlightsTab = _selectedCategory == 'Flights';
    final filtered = _filteredPlaces;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeHeader(
          searchController: _searchController,
          onSearchChanged: (value) {
            setState(() {
              _searchQuery = value;
            });
          },
          onClearSearch: _onClearSearch,
        ),
        const SizedBox(height: 20),
        CategoryBar(
          selectedCategory: _selectedCategory,
          onCategorySelected: (category) {
            setState(() {
              _selectedCategory = category;
            });
          },
        ),
        const SizedBox(height: 22),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isFlightsTab ? 'Available Flights' : 'Popular Destinations',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF232323),
                ),
              ),
              if (isFlightsTab && !_isLoading && _errorMessage == null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECE9FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${filtered.length} chuyến bay',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6357CC),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: _buildDestinationsArea(isFlightsTab: isFlightsTab),
        ),
      ],
    );
  }

  Widget _buildDestinationsArea({required bool isFlightsTab}) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF6357CC),
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 48,
                color: Color(0xFF9E9E9E),
              ),
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF555555),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _loadPlaces,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6357CC),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final places = _filteredPlaces;
    if (places.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadPlaces,
        color: const Color(0xFF6357CC),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            const SizedBox(height: 60),
            Center(
              child: Text(
                isFlightsTab
                    ? 'Không tìm thấy chuyến bay phù hợp.'
                    : 'No destinations found.',
                style: const TextStyle(
                  color: Color(0xFF757575),
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (isFlightsTab) {
      return RefreshIndicator(
        onRefresh: _loadPlaces,
        color: const Color(0xFF6357CC),
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: places.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final flight = places[index];
            return FlightCard(
              place: flight,
              onFavoriteTap: () => _toggleFavorite(flight.id),
              onBookTap: () => _openFlightBooking(flight),
            );
          },
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadPlaces,
      color: const Color(0xFF6357CC),
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        physics: const AlwaysScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.92,
        ),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return PlaceCard(
            place: place,
            onFavoriteTap: () => _toggleFavorite(place.id),
          );
        },
      ),
    );
  }

  Widget _buildBookingsTab() {
    final topPadding = MediaQuery.paddingOf(context).top;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(20, topPadding + 20, 20, 22),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF7B61FF), Color(0xFF6357CC)],
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Vé đã đặt',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Lịch sử đặt vé và thanh toán của bạn',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildBookingsBody()),
      ],
    );
  }

  Widget _buildBookingsBody() {
    if (_isLoadingBookings) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF6357CC)),
      );
    }

    if (_bookingsError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 46,
                color: Color(0xFF9E9E9E),
              ),
              const SizedBox(height: 10),
              Text(
                _bookingsError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF555555), fontSize: 13),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                onPressed: _loadBookings,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6357CC),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    if (_bookings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.airplane_ticket_outlined,
                size: 60,
                color: Color(0xFFB3ACE6),
              ),
              const SizedBox(height: 12),
              const Text(
                'Bạn chưa đặt chuyến bay nào.',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF424242),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _currentNavIndex = 0;
                    _selectedCategory = 'Flights';
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6357CC),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.flight_takeoff_rounded, size: 18),
                label: const Text('Khám phá chuyến bay'),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadBookings,
      color: const Color(0xFF6357CC),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: _bookings.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final booking = _bookings[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      booking.bookingCode,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color(0xFF6357CC),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F7EC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'ĐÃ THANH TOÁN',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F9D55),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${booking.airline} • ${booking.flightCode} (${booking.route})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: Color(0xFF232323),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${booking.departureTime} - ${booking.arrivalTime} (${booking.flightDuration}) • Ghế ${booking.seatNumber}',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF616161)),
                ),
                const SizedBox(height: 4),
                Text(
                  'Hành lý: ${booking.baggageOption}',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF616161)),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tiện ích: ${booking.hasWifi ? 'Có Wifi' : 'Không Wifi'} • ${booking.hasMeal ? 'Có đồ ăn' : 'Không đồ ăn'}',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF616161)),
                ),
                const Divider(height: 18, color: Color(0xFFEEEEEE)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      booking.passengerName,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      CurrencyFormatter.formatVnd(booking.totalPriceVnd),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6357CC),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
