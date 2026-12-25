import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants/app_colors.dart';
import '../constants/app_styles.dart';

class CategorySelector extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final categories = [
      _CategoryItem(
        label: 'Hotels',
        icon: FontAwesomeIcons.hotel,
        backgroundColor: AppColors.hotelsCard,
        iconColor: AppColors.hotelsIcon,
      ),
      _CategoryItem(
        label: 'Flights',
        icon: FontAwesomeIcons.planeDeparture,
        backgroundColor: AppColors.flightsCard,
        iconColor: AppColors.flightsIcon,
      ),
      _CategoryItem(
        label: 'All',
        icon: FontAwesomeIcons.earthAsia,
        backgroundColor: AppColors.allCard,
        iconColor: AppColors.allIcon,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: categories.map((item) {
          final isSelected = selectedCategory == item.label;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: item.label == 'All' ? 0 : 12,
              ),
              child: GestureDetector(
                onTap: () => onCategorySelected(item.label),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 68,
                      decoration: BoxDecoration(
                        color: item.backgroundColor,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? item.iconColor
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: FaIcon(
                          item.icon,
                          color: item.iconColor,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.label,
                      style: AppStyles.categoryLabel.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected
                            ? AppColors.primaryEnd
                            : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _CategoryItem {
  final String label;
  final FaIconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const _CategoryItem({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });
}
