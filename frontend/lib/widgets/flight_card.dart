import 'package:material_ui/material_ui.dart';

import '../core/utils/currency_formatter.dart';
import '../models/place.dart';

/// Rich flight information card displaying seat class, availability, duration,
/// baggage allowance, Wi-Fi/meal amenities, price, and a booking button.
class FlightCard extends StatelessWidget {
  const FlightCard({
    super.key,
    required this.place,
    required this.onFavoriteTap,
    required this.onBookTap,
  });

  final Place place;
  final VoidCallback onFavoriteTap;
  final VoidCallback onBookTap;

  @override
  Widget build(BuildContext context) {
    final availableSeats = place.availableSeats ?? 0;
    final hasSeats = availableSeats > 0;
    final hasWifi = place.hasWifi ?? false;
    final hasMeal = place.hasMeal ?? false;
    final price = place.priceVnd ?? 0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 14),
            _buildRouteTimeline(),
            const SizedBox(height: 14),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            const SizedBox(height: 12),
            _InfoRow(
              icon: Icons.event_seat_rounded,
              iconColor: const Color(0xFF6357CC),
              label: 'Ghế ngồi',
              value:
                  '${place.seatClass ?? 'Economy'} • Còn $availableSeats ghế',
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.schedule_rounded,
              iconColor: const Color(0xFFFE9C5E),
              label: 'Thời gian bay',
              value:
                  '${place.flightDuration ?? '-'} (${place.departureTime ?? '--:--'} - ${place.arrivalTime ?? '--:--'})',
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.luggage_rounded,
              iconColor: const Color(0xFF3EC8BC),
              label: 'Hành lý',
              value: place.baggageAllowance ?? 'Chưa cập nhật',
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _AmenityChip(
                  icon: hasWifi ? Icons.wifi_rounded : Icons.wifi_off_rounded,
                  label: hasWifi ? 'Có Wifi' : 'Không Wifi',
                  active: hasWifi,
                  activeColor: const Color(0xFF1F9D55),
                  activeBg: const Color(0xFFE6F7EC),
                ),
                _AmenityChip(
                  icon: hasMeal
                      ? Icons.restaurant_rounded
                      : Icons.no_meals_rounded,
                  label: hasMeal ? 'Có đồ ăn' : 'Không đồ ăn',
                  active: hasMeal,
                  activeColor: const Color(0xFFD97706),
                  activeBg: const Color(0xFFFFF4E5),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      CurrencyFormatter.formatVnd(price),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6357CC),
                      ),
                    ),
                    const Text(
                      '/ khách',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: hasSeats ? onBookTap : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6357CC),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xFFDADADA),
                    disabledForegroundColor: const Color(0xFF757575),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 11,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.confirmation_number_rounded, size: 18),
                  label: Text(
                    hasSeats ? 'Đặt vé' : 'Hết vé',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isBusiness = place.seatClass?.toLowerCase() == 'business';

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFECE9FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.flight_takeoff_rounded,
            color: Color(0xFF6357CC),
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                place.airline ?? 'Airline',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF232323),
                ),
              ),
              Text(
                '${place.flightCode ?? '-'} • Đến ${place.name}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF757575),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isBusiness
                ? const Color(0xFFFFF3E0)
                : const Color(0xFFECE9FF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            place.seatClass ?? 'Economy',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isBusiness
                  ? const Color(0xFFE65100)
                  : const Color(0xFF6357CC),
            ),
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          onPressed: onFavoriteTap,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
          icon: Icon(
            place.isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            color: place.isFavorite
                ? const Color(0xFFF75555)
                : const Color(0xFF9E9E9E),
            size: 22,
          ),
          tooltip: 'Yêu thích',
        ),
      ],
    );
  }

  Widget _buildRouteTimeline() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FB),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                place.departureTime ?? '--:--',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF232323),
                ),
              ),
              Text(
                place.departureAirport ?? 'SGN',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6357CC),
                ),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Text(
                    place.flightDuration ?? '-',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF757575),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.circle,
                        size: 7,
                        color: Color(0xFF6357CC),
                      ),
                      Expanded(
                        child: Container(
                          height: 1.5,
                          color: const Color(0xFFCBC6F2),
                        ),
                      ),
                      const Icon(
                        Icons.flight_rounded,
                        size: 18,
                        color: Color(0xFF6357CC),
                      ),
                      Expanded(
                        child: Container(
                          height: 1.5,
                          color: const Color(0xFFCBC6F2),
                        ),
                      ),
                      const Icon(
                        Icons.location_on_rounded,
                        size: 12,
                        color: Color(0xFFF77777),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Bay thẳng',
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF8C8C8C),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                place.arrivalTime ?? '--:--',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF232323),
                ),
              ),
              Text(
                place.arrivalAirport ?? 'DST',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6357CC),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 17, color: iconColor),
        const SizedBox(width: 8),
        SizedBox(
          width: 96,
          child: Text(
            '$label:',
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF757575),
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF232323),
            ),
          ),
        ),
      ],
    );
  }
}

class _AmenityChip extends StatelessWidget {
  const _AmenityChip({
    required this.icon,
    required this.label,
    required this.active,
    required this.activeColor,
    required this.activeBg,
  });

  final IconData icon;
  final String label;
  final bool active;
  final Color activeColor;
  final Color activeBg;

  @override
  Widget build(BuildContext context) {
    final fg = active ? activeColor : const Color(0xFF757575);
    final bg = active ? activeBg : const Color(0xFFF0F0F2);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: fg),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
