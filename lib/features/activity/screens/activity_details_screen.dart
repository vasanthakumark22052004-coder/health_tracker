import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_tracker/core/theme/theme.dart';
import 'package:health_tracker/models/health_models.dart';
import 'package:health_tracker/providers/health_providers.dart';
import 'package:intl/intl.dart';

class ActivityDetailsScreen extends ConsumerWidget {
  const ActivityDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activitiesAsync = ref.watch(activitiesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Activity Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatSummary(),
            const SizedBox(height: 30),
            Text("Weekly Progress", style: AppTextStyles.headlineMedium),
            const SizedBox(height: 20),
            _buildChart(),
            const SizedBox(height: 30),
            Text("Recent Activities", style: AppTextStyles.headlineMedium),
            const SizedBox(height: 16),
            activitiesAsync.when(
              data: (activities) => Column(
                children: activities
                    .map((activity) => _buildActivityItem(context, activity))
                    .toList(),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Text('Error: $err'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatSummary() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard("Steps", "7,543", FontAwesomeIcons.shoePrints),
        _buildStatCard("Calories", "860", FontAwesomeIcons.fire),
        _buildStatCard("Active", "45 min", FontAwesomeIcons.clock),
      ],
    );
  }

  Widget _buildChart() {
    return Container(
      height: 300,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const days = [
                    'Mon',
                    'Tue',
                    'Wed',
                    'Thu',
                    'Fri',
                    'Sat',
                    'Sun'
                  ];
                  if (value.toInt() >= 0 && value.toInt() < days.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(days[value.toInt()],
                          style: AppTextStyles.bodyMedium),
                    );
                  }
                  return const Text('');
                },
                interval: 1,
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 6,
          maxY: 12000,
          minY: 0,
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 5000),
                FlSpot(1, 8000),
                FlSpot(2, 6000),
                FlSpot(3, 9500),
                FlSpot(4, 7000),
                FlSpot(5, 11000),
                FlSpot(6, 7543),
              ],
              isCurved: true,
              color: AppColors.primary,
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.primary.withOpacity(0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          FaIcon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 8),
          Text(value,
              style: AppTextStyles.headlineMedium.copyWith(fontSize: 18)),
          Text(label, style: AppTextStyles.bodyMedium.copyWith(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildActivityItem(BuildContext context, ActivityModel activity) {
    IconData icon;
    Color color;

    switch (activity.type.toLowerCase()) {
      case 'walking':
        icon = FontAwesomeIcons.personWalking;
        color = Colors.green;
        break;
      case 'cycling':
        icon = FontAwesomeIcons.bicycle;
        color = Colors.blue;
        break;
      case 'running':
        icon = FontAwesomeIcons.personRunning;
        color = Colors.orange;
        break;
      default:
        icon = FontAwesomeIcons.person;
        color = Colors.grey;
    }

    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColors.surface,
            title: Text(activity.type,
                style: const TextStyle(color: Colors.white)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Distance: ${activity.value} ${activity.unit}",
                    style: const TextStyle(color: Colors.white70)),
                Text("Duration: ${activity.durationMinutes} min",
                    style: const TextStyle(color: Colors.white70)),
                Text("Calories: ${activity.caloriesBurned} kcal",
                    style: const TextStyle(color: Colors.white70)),
                Text(
                    "Date: ${DateFormat('MMM d, yyyy').format(activity.timestamp)}",
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Close",
                      style: TextStyle(color: AppColors.primary))),
            ],
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: FaIcon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(activity.type,
                    style: AppTextStyles.headlineMedium.copyWith(fontSize: 16)),
                Text(
                    "${activity.value} ${activity.unit} - ${activity.durationMinutes} min",
                    style: AppTextStyles.bodyMedium),
              ],
            ),
            const Spacer(),
            IconButton(
              // Explicit button for the arrow
              icon: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.grey),
              onPressed: () {
                // Duplicate dialog logic or just let the container tap handle it.
                // Since the user specificially said "> button", giving it an onPressed ensures it works even if they just peck the icon.
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: AppColors.surface,
                    title: Text(activity.type,
                        style: const TextStyle(color: Colors.white)),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Distance: ${activity.value} ${activity.unit}",
                            style: const TextStyle(color: Colors.white70)),
                        Text("Duration: ${activity.durationMinutes} min",
                            style: const TextStyle(color: Colors.white70)),
                        Text("Calories: ${activity.caloriesBurned} kcal",
                            style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Close",
                              style: TextStyle(color: AppColors.primary))),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
