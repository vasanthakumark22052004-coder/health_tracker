import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_tracker/core/theme/theme.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Health Insights")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Weekly Trends", style: AppTextStyles.headlineMedium),
            const SizedBox(height: 20),
            _buildChartContainer(
              title: "Steps History",
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          if (value.toInt() >= 0 &&
                              value.toInt() < days.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(days[value.toInt()],
                                  style: AppTextStyles.bodyMedium),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    _buildBarGroup(0, 5000, Colors.blue),
                    _buildBarGroup(1, 8000, Colors.blue),
                    _buildBarGroup(2, 6000, Colors.blue),
                    _buildBarGroup(3, 9500, Colors.blue),
                    _buildBarGroup(4, 7000, Colors.blue),
                    _buildBarGroup(5, 11000, AppColors.secondary), // Peak
                    _buildBarGroup(6, 7543, AppColors.primary), // Today
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text("Recommendations", style: AppTextStyles.headlineMedium),
            const SizedBox(height: 16),
            _buildRecommendationCard(
              "Improve Sleep Quality",
              "Try to go to bed 30 mins earlier to increase deep sleep duration.",
              FontAwesomeIcons.moon,
              Colors.deepPurpleAccent,
            ),
            const SizedBox(height: 12),
            _buildRecommendationCard(
              "Hydration Alert",
              "You met your water goal 4 times this week. Keep it up!",
              FontAwesomeIcons.bottleWater,
              Colors.blueAccent,
            ),
            const SizedBox(height: 12),
            _buildRecommendationCard(
              "Active Zone",
              "Great job maintaining 10k steps for 3 days!",
              FontAwesomeIcons.fire,
              Colors.orangeAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartContainer({required String title, required Widget child}) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: AppTextStyles.headlineMedium.copyWith(fontSize: 18)),
          const SizedBox(height: 20),
          Expanded(child: child),
        ],
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildRecommendationCard(
      String title, String description, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: FaIcon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: AppTextStyles.headlineMedium.copyWith(fontSize: 16)),
                const SizedBox(height: 4),
                Text(description,
                    style: AppTextStyles.bodyMedium
                        .copyWith(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
