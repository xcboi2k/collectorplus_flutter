import 'package:flutter/material.dart';

import 'package:collectorplus_flutter/core/theme/app_colors.dart';

class DashboardHeader extends StatelessWidget {
  final String? username;
  final VoidCallback? onMenuPressed;

  const DashboardHeader({super.key, this.username, this.onMenuPressed});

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
          // LEFT SIDE
          Expanded(
            child: Row(
              children: [
                // PROFILE IMAGE
                Container(
                  width: 60,
                  height: 60,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    image: const DecorationImage(
                      image: AssetImage(
                        'assets/images/collector-plus_icon.png',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // TEXTS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Welcome!",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      Text(
                        username ?? "User",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // MENU BUTTON
          IconButton(
            onPressed: onMenuPressed,
            icon: const Icon(Icons.menu, color: Colors.white, size: 40),
          ),
        ],
      ),
    );
  }
}
