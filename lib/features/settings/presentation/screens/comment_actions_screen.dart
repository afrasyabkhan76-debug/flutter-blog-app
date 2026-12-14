import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class CommentActionsScreen extends StatelessWidget {
  final VoidCallback onReport;
  final VoidCallback onBlock;
  final VoidCallback onDismiss;

  const CommentActionsScreen({
    super.key,
    required this.onReport,
    required this.onBlock,
    required this.onDismiss,
  });

  Widget _action({
    required String title,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return SizedBox(
      height: 43,
      width: double.infinity,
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
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _action(
            title: 'Report This Comment',
            onTap: onReport,
            color: AppColors.red,
          ),
          const Divider(color: Color(0xFF252525), height: 1),
          _action(
            title: 'Block User',
            onTap: onBlock,
            color: AppColors.red,
          ),
          const Divider(color: Color(0xFF252525), height: 1),
          _action(
            title: 'Dismiss',
            onTap: onDismiss,
          ),
        ],
      ),
    );
  }
}
