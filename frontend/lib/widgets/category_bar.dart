import 'package:material_ui/material_ui.dart';

/// Quick category filter row displaying Hotels, Flights, and All cards.
class CategoryBar extends StatelessWidget {
  const CategoryBar({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _CategoryItem(
              label: 'Hotels',
              icon: Icons.apartment_rounded,
              backgroundColor: const Color(0xFFFDE6D8),
              iconColor: const Color(0xFFFE9C5E),
              isSelected: selectedCategory == 'Hotels',
              onTap: () => onCategorySelected('Hotels'),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _CategoryItem(
              label: 'Flights',
              icon: Icons.flight_takeoff_rounded,
              backgroundColor: const Color(0xFFFCE1E4),
              iconColor: const Color(0xFFF77777),
              isSelected: selectedCategory == 'Flights',
              onTap: () => onCategorySelected('Flights'),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _CategoryItem(
              label: 'All',
              icon: Icons.public_rounded,
              backgroundColor: const Color(0xFFDCF4F2),
              iconColor: const Color(0xFF3EC8BC),
              isSelected: selectedCategory == 'All',
              onTap: () => onCategorySelected('All'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 70,
            width: double.infinity,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(18),
              border: isSelected
                  ? Border.all(color: iconColor, width: 2)
                  : Border.all(color: Colors.transparent, width: 2),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 30,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: const Color(0xFF313131),
            ),
          ),
        ],
      ),
    );
  }
}
