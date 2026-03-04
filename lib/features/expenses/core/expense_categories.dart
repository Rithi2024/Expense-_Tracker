import 'package:flutter/material.dart';

class ExpenseCategoryStyle {
  final Color color;
  final IconData icon;

  const ExpenseCategoryStyle({required this.color, required this.icon});
}

class ExpenseCategories {
  static const all = <String>[
    'All',
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Entertainment',
    'Other',
  ];

  static const addable = <String>[
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Entertainment',
    'Other',
  ];

  static ExpenseCategoryStyle styleOf(String category) {
    switch (category) {
      case 'Food':
        return const ExpenseCategoryStyle(
          color: Color(0xFFEF4444),
          icon: Icons.fastfood_rounded,
        );
      case 'Transport':
        return const ExpenseCategoryStyle(
          color: Color(0xFF3B82F6),
          icon: Icons.directions_car_rounded,
        );
      case 'Shopping':
        return const ExpenseCategoryStyle(
          color: Color(0xFFF59E0B),
          icon: Icons.shopping_bag_rounded,
        );
      case 'Bills':
        return const ExpenseCategoryStyle(
          color: Color(0xFF10B981),
          icon: Icons.receipt_long_rounded,
        );
      case 'Entertainment':
        return const ExpenseCategoryStyle(
          color: Color(0xFF8B5CF6),
          icon: Icons.movie_rounded,
        );
      default:
        return const ExpenseCategoryStyle(
          color: Color(0xFF6B7280),
          icon: Icons.category_rounded,
        );
    }
  }
}
