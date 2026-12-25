import 'package:flutter/material.dart';
import '../../controllers/booking_controller.dart';
import '../../controllers/place_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../models/booking.dart';
import '../../models/place.dart';
import 'place_card.dart';

/// Combined Bookings & Favorites tab with live cancellation and unfavorite actions.
class BookingsTab extends StatefulWidget {
  final PlaceController placeController;
  final BookingController bookingController;
  final ValueChanged<Place> onPlaceTapped;
  final VoidCallback onExplorePressed;

  const BookingsTab({
    super.key,
    required this.placeController,
    required this.bookingController,
    required this.onPlaceTapped,
    required this.onExplorePressed,
  });

  @override
  State<BookingsTab> createState() => _BookingsTabState();
}

class _BookingsTabState extends State<BookingsTab> {
  int _sectionIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Trips',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildToggleButton(index: 0, label: 'My Bookings'),
                    const SizedBox(width: 10),
                    _buildToggleButton(index: 1, label: 'Favorites'),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: _sectionIndex == 0 ? _buildBookingsList() : _buildFavoritesGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton({required int index, required String label}) {
    final isSelected = _sectionIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _sectionIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryPurple : AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primaryPurple : Colors.grey.shade300,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookingsList() {
    return ListenableBuilder(
      listenable: widget.bookingController,
      builder: (context, _) {
        final bookings = widget.bookingController.bookings;

        if (widget.bookingController.isLoading && bookings.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryPurple),
          );
        }

        if (bookings.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.luggage_outlined,
                    size: 52,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'No bookings yet.',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Choose a destination and tap Book Now to plan your trip.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: widget.onExplorePressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPurple,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Explore Destinations'),
                  ),
                ],
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: widget.bookingController.fetchBookings,
          color: AppColors.primaryPurple,
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            itemCount: bookings.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => _buildBookingCard(bookings[index]),
          ),
        );
      },
    );
  }

  Widget _buildBookingCard(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              booking.placeImageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80,
                height: 80,
                color: Colors.grey.shade300,
                alignment: Alignment.center,
                child: const Icon(Icons.landscape_outlined, color: AppColors.textSecondary),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.placeName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${booking.guestName} • ${booking.guests} guests',
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 2),
                Text(
                  'Check-in: ${booking.checkInDate}',
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${booking.totalPrice.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryPurple,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () async {
                        final ok = await widget.bookingController.cancelBooking(booking.id);
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              ok
                                  ? 'Cancelled booking for ${booking.placeName}.'
                                  : 'Could not cancel booking.',
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.favoriteRed),
                      label: const Text(
                        'Cancel',
                        style: TextStyle(color: AppColors.favoriteRed),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesGrid() {
    return ListenableBuilder(
      listenable: widget.placeController,
      builder: (context, _) {
        final favorites = widget.placeController.favoritePlaces;

        if (favorites.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 52, color: AppColors.textSecondary),
                  SizedBox(height: 12),
                  Text(
                    'No favorite destinations yet.',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Tap the heart icon on any place card to save it here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.92,
          ),
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final place = favorites[index];
            return PlaceCard(
              place: place,
              isFavorite: true,
              onTap: () => widget.onPlaceTapped(place),
              onFavoriteToggle: () => widget.placeController.toggleFavorite(place.id),
            );
          },
        );
      },
    );
  }
}
