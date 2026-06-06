import 'package:flutter/material.dart';
import 'package:collectorplus_flutter/core/utils/currency_formatter.dart';

class DashboardCategoryItem extends StatelessWidget {
  final IconData icon;
  final String categoryName;
  final num? total;
  final Color iconColor;

  const DashboardCategoryItem({
    super.key,
    required this.icon,
    required this.categoryName,
    this.total,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ICON
          Icon(icon, size: 24, color: iconColor),

          const SizedBox(width: 10),

          // TEXT BLOCK
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  categoryName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                // TOTAL (optional like your commented RN code)
                if (total != null)
                  Text(
                    CurrencyFormatter.formatPeso(total ?? 0),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                      color: Colors.black,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
