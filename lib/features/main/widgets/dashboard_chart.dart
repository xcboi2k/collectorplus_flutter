import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import 'dashboard_category_item.dart';

class DashboardChart extends StatelessWidget {
  final String title;
  final List<ChartData> chartData;

  const DashboardChart({
    super.key,
    required this.title,
    required this.chartData,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TITLE
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          // CONTENT
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PIE CHART
              Expanded(
                flex: 7,
                child: SizedBox(
                  height: 200,
                  child: PieChart(
                    PieChartData(
                      sections: chartData.map((item) {
                        return PieChartSectionData(
                          value: item?.amount.toDouble(),
                          color: item?.color,
                          title: '',
                          radius: 60,
                        );
                      }).toList(),
                      centerSpaceRadius: 30,
                      sectionsSpace: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // CATEGORY LIST
              Expanded(
                flex: 3,
                child: SizedBox(
                  height: 200,
                  child: SingleChildScrollView(
                    child: Column(
                      children: chartData.map((item) {
                        return DashboardCategoryItem(
                          icon: item?.icon,
                          categoryName: item?.category,
                          total: item?.amount,
                          iconColor: item?.color,
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
