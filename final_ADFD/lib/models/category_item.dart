import 'package:flutter/material.dart';

/// Immutable UI model describing a destination filter category button.
class CategoryItem {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const CategoryItem({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });
}
