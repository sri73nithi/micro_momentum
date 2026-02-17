import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Progress')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text("Weekly Completion", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            AspectRatio(
              aspectRatio: 1.7,
              child: BarChart(
                BarChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          if (value.toInt() < days.length) {
                             return Text(days[value.toInt()], style: const TextStyle(color: Colors.grey));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: AppColors.primary, width: 16)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 10, color: AppColors.habitColors[1], width: 16)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 14, color: AppColors.habitColors[2], width: 16)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: AppColors.habitColors[3], width: 16)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 13, color: AppColors.habitColors[4], width: 16)]),
                    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 10, color: AppColors.habitColors[5], width: 16)]),
                    BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 16, color: AppColors.secondary, width: 16)]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Consistency Score", style: TextStyle(color: Colors.white)),
                  Text("85%", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 20)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
