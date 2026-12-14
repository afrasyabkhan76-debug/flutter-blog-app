import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<IconData> _icons = [
    Icons.home_outlined,
    Icons.search,
    Icons.bookmark_border,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_icons.length, (index) {
          final selected = currentIndex == index;

          return IconButton(
            onPressed: () => onTap(index),
            icon: Icon(
              _icons[index],
              color: selected ? AppColors.primary : Colors.white54,
              size: 22,
            ),
          );
        }),
      ),
    );
  }
}
