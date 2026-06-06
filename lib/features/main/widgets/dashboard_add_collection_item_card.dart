import 'package:flutter/material.dart';

import 'package:collectorplus_flutter/core/theme/app_colors.dart';

class DashboardAddCollectionItemCard extends StatelessWidget {
  final bool hasData;
  final VoidCallback? onAddPressed;

  const DashboardAddCollectionItemCard({
    super.key,
    required this.hasData,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12, bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary100.withOpacity(0.10),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary100.withOpacity(0.20)),
      ),
      child: Row(
        children: [
          // LEFT CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasData ? "Add New Collection Item" : "Start Your Collection",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  hasData
                      ? "Keep tracking your valuable items and insights in one place"
                      : "Begin your journey by adding your first collection item",
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 16),

                // CTA BUTTON
                ElevatedButton(
                  onPressed: onAddPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary100,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Add Collection Item",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // RIGHT ICON
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: AppColors.primary100.withOpacity(0.20),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text("📦", style: TextStyle(fontSize: 28)),
            ),
          ),
        ],
      ),
    );
  }
}
