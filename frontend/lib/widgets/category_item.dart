import 'package:material_ui/material_ui.dart';

enum Category {
  hotels('Hotels', Icons.apartment_rounded, Color(0xffcc641d)),
  flights('Flights', Icons.flight_takeoff_rounded, Color(0xffd34762)),
  all('All', Icons.grid_view_rounded, Color(0xff008d89));

  const Category(this.label, this.icon, this.color);
  final String label;
  final IconData icon;
  final Color color;
}

class CategoryItem extends StatelessWidget {
  const CategoryItem(
    this.category, {
    super.key,
    required this.selected,
    required this.onTap,
  });
  final Category category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = category.color;
    return Expanded(
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: color.withValues(alpha: 0.11),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: selected ? color : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                children: [
                  Icon(category.icon, color: color, size: 25),
                  const SizedBox(height: 4),
                  Text(
                    category.label,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
