import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class MenuSettingsScreen extends StatelessWidget {
  final VoidCallback onDisplaySettings;
  final VoidCallback onFollow;
  final VoidCallback onBlock;
  final VoidCallback onReport;

  const MenuSettingsScreen({
    super.key,
    required this.onDisplaySettings,
    required this.onFollow,
    required this.onBlock,
    required this.onReport,
  });

  Widget _menuItem({
    required String title,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 43,
      child: TextButton(
        onPressed: onTap,
        child: Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 15),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _menuItem(
            title: 'Display Settings',
            onTap: onDisplaySettings,
            color: AppColors.primary,
          ),
          const Divider(color: Color(0xFF252525), height: 1),
          _menuItem(
            title: 'Follow This Author',
            onTap: onFollow,
          ),
          const Divider(color: Color(0xFF252525), height: 1),
          _menuItem(
            title: 'Block Author',
            onTap: onBlock,
            color: AppColors.red,
          ),
          const Divider(color: Color(0xFF252525), height: 1),
          _menuItem(
            title: 'Report This Blog',
            onTap: onReport,
            color: AppColors.red,
          ),
          const SizedBox(height: 7),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
