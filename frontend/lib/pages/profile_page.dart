import 'package:flutter/material.dart';

/// User Profile & Settings page (Bottom Navigation Tab 3).
class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.totalDestinations,
    required this.favoriteCount,
    required this.bookedTripsCount,
    required this.onOpenTrips,
  });

  final int totalDestinations;
  final int favoriteCount;
  final int bookedTripsCount;
  final VoidCallback onOpenTrips;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notificationsEnabled = true;
  String _currency = 'USD (\$)';

  void _showCurrencyDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Select Currency'),
        children: ['USD (\$)', 'VND (₫)', 'EUR (€)'].map((currency) {
          return SimpleDialogOption(
            onPressed: () {
              setState(() {
                _currency = currency;
              });
              Navigator.of(context).pop();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                currency,
                style: TextStyle(
                  fontWeight: _currency == currency
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: _currency == currency
                      ? const Color(0xFF6357CC)
                      : const Color(0xFF1F2937),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'TASC Travel',
      applicationVersion: '1.0.0',
      applicationIcon: const CircleAvatar(
        backgroundColor: Color(0xFF6357CC),
        child: Icon(Icons.flight_takeoff_rounded, color: Colors.white),
      ),
      children: const [
        Text(
          'Full-stack travel mobile application powered by Spring Boot 3 and Flutter.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20, topPadding + 24, 20, 28),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF8F67E8), Color(0xFF6357CC)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person_rounded,
                    size: 36,
                    color: Color(0xFF6357CC),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Luyen Viet Hao',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'TASC Travel Explorer',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                _buildStatCard('Destinations', '${widget.totalDestinations}'),
                const SizedBox(width: 12),
                _buildStatCard('Favorites', '${widget.favoriteCount}'),
                const SizedBox(width: 12),
                _buildStatCard('Booked', '${widget.bookedTripsCount}'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.favorite_rounded,
                        color: Color(0xFFF44336),
                      ),
                      title: const Text('Saved Places & Trips'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: widget.onOpenTrips,
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(
                        Icons.notifications_active_rounded,
                        color: Color(0xFF6357CC),
                      ),
                      title: const Text('Travel Deal Alerts'),
                      value: _notificationsEnabled,
                      activeThumbColor: const Color(0xFF6357CC),
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.payments_rounded,
                        color: Color(0xFF3EC8BC),
                      ),
                      title: const Text('Currency'),
                      subtitle: Text(_currency),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: _showCurrencyDialog,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.info_outline_rounded,
                        color: Color(0xFFFE9C5E),
                      ),
                      title: const Text('About TASC Travel'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: _showAboutDialog,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6357CC),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
