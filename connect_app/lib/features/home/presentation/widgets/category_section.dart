import 'package:flutter/material.dart';

import '../../../../shared/design/spacing.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  static const categories = [
    ("⚽", "Football"),
    ("🏸", "Badminton"),
    ("☕", "Coffee"),
    ("🎮", "Gaming"),
    ("🏃", "Running"),
    ("🚴", "Cycling"),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) =>
            const SizedBox(width: ConnectSpacing.sm),
        itemBuilder: (_, index) {
          final item = categories[index];

          return Chip(
            label: Text(
              "${item.$1} ${item.$2}",
            ),
          );
        },
      ),
    );
  }
}