import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../controllers/booking_controller.dart';
import '../../controllers/place_controller.dart';
import '../../core/config/api_config.dart';
import '../../core/constants/app_colors.dart';

/// User profile tab displaying live travel statistics and Spring Boot backend status.
class ProfileTab extends StatelessWidget {
  final PlaceController placeController;
  final BookingController bookingController;
  final ApiConfig apiConfig;
  final ValueListenable<bool> isUsingFallbackApi;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenBookings;

  const ProfileTab({
    super.key,
    required this.placeController,
    required this.bookingController,
    required this.apiConfig,
    required this.isUsingFallbackApi,
    required this.onOpenSearch,
    required this.onOpenBookings,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([placeController, bookingController, isUsingFallbackApi]),
      builder: (context, _) {
        final fallback = isUsingFallbackApi.value;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 48, 20, 28),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.gradientStart, AppColors.gradientEnd],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                  ),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person_rounded,
                        size: 34,
                        color: AppColors.primaryPurple,
                      ),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi Guy!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'TASC Travel Member',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _StatCard(
                          label: 'Destinations',
                          value: '${placeController.places.length}',
                          icon: Icons.explore_rounded,
                        ),
                        const SizedBox(width: 10),
                        _StatCard(
                          label: 'Favorites',
                          value: '${placeController.favoritePlaces.length}',
                          icon: Icons.favorite_rounded,
                        ),
                        const SizedBox(width: 10),
                        _StatCard(
                          label: 'Bookings',
                          value: '${bookingController.bookings.length}',
                          icon: Icons.work_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                fallback ? Icons.offline_bolt : Icons.cloud_done_outlined,
                                color: fallback ? Colors.orange : Colors.green,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                fallback ? 'Offline Fallback Mode' : 'Spring Boot API Connected',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            apiConfig.getAllPlaceUri.toString(),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () async {
                              await Future.wait([
                                placeController.fetchPlaces(),
                                bookingController.fetchBookings(),
                              ]);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Synced destinations and bookings.'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            icon: const Icon(Icons.sync),
                            label: const Text('Sync with Backend'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryPurple,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      tileColor: AppColors.surfaceWhite,
                      leading: const Icon(Icons.search_rounded, color: AppColors.primaryPurple),
                      title: const Text('Search & Filter Destinations'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: onOpenSearch,
                    ),
                    const SizedBox(height: 8),
                    ListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      tileColor: AppColors.surfaceWhite,
                      leading: const Icon(Icons.luggage_outlined, color: AppColors.primaryPurple),
                      title: const Text('View My Bookings & Favorites'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: onOpenBookings,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primaryPurple, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
