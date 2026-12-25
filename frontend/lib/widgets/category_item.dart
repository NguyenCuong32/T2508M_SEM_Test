import 'package:material_ui/material_ui.dart';

enum PlaceCategory { hotels, flights, all }

extension PlaceCategoryExtension on PlaceCategory {
  String get label {
    switch (this) {
      case PlaceCategory.hotels:
        return 'Hotels';
      case PlaceCategory.flights:
        return 'Flights';
      case PlaceCategory.all:
        return 'All';
    }
  }

  IconData get icon {
    switch (this) {
      case PlaceCategory.hotels:
        return Icons.hotel_rounded;
      case PlaceCategory.flights:
        return Icons.flight_takeoff_rounded;
      case PlaceCategory.all:
        return Icons.apps_rounded;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case PlaceCategory.hotels:
        return const Color(0xFFFEECE6);
      case PlaceCategory.flights:
        return const Color(0xFFFDE7EB);
      case PlaceCategory.all:
        return const Color(0xFFE3F6F5);
    }
  }

  Color get iconColor {
    switch (this) {
      case PlaceCategory.hotels:
        return const Color(0xFFEA8B56);
      case PlaceCategory.flights:
        return const Color(0xFFE96B84);
      case PlaceCategory.all:
        return const Color(0xFF39A7A2);
    }
  }
}

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final PlaceCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 68,
            width: double.infinity,
            decoration: BoxDecoration(
              color: category.backgroundColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF6357CC)
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Icon(category.icon, color: category.iconColor, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            category.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? const Color(0xFF6357CC)
                  : const Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }
}
