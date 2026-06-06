import 'package:flutter/material.dart';

import '../../../shared/widgets/skeleton.dart';

class DashboardSkeleton extends StatelessWidget {
  const DashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // CHART
        const Skeleton(height: 200, width: double.infinity),

        const SizedBox(height: 12),

        // HERO CARD
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            children: [
              Skeleton(width: 120, height: 12),
              SizedBox(height: 12),
              Skeleton(width: 180, height: 40),
              SizedBox(height: 8),
              Skeleton(width: 150, height: 12),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // STATS ROW
        Row(
          children: const [
            Expanded(
              child: Skeleton(height: 90, margin: EdgeInsets.only(right: 8)),
            ),
            Expanded(
              child: Skeleton(height: 90, margin: EdgeInsets.only(left: 8)),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // INSIGHT CARD
        const Skeleton(height: 110),

        const SizedBox(height: 16),

        // CATEGORY CARD
        const Skeleton(height: 110),
      ],
    );
  }
}
