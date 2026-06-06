import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class ScreenHeader extends StatelessWidget {
  final String title;
  final IconData? rightIcon;
  final double rightIconSize;
  final VoidCallback? onPressRightIcon;

  const ScreenHeader({
    super.key,
    required this.title,
    this.rightIcon,
    this.rightIconSize = 24,
    this.onPressRightIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 48, bottom: 24, left: 16, right: 16),
      decoration: const BoxDecoration(
        color: AppColors.primary100,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          if (rightIcon != null)
            IconButton(
              onPressed: onPressRightIcon,
              icon: Icon(rightIcon, color: Colors.white, size: rightIconSize),
            ),
        ],
      ),
    );
  }
}
