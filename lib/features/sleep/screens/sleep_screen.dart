import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_tracker/core/theme/theme.dart';

class SleepScreen extends StatelessWidget {
  const SleepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sleep Tracking")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: Column(
                children: [
                  const FaIcon(FontAwesomeIcons.moon,
                      size: 50, color: Colors.deepPurpleAccent),
                  const SizedBox(height: 10),
                  Text(
                    "7h 30m",
                    style: AppTextStyles.headlineLarge.copyWith(fontSize: 40),
                  ),
                  Text("Sleep Duration", style: AppTextStyles.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _buildSleepStat("Deep Sleep", "2h 15m", 30, Colors.deepPurple),
            _buildSleepStat("Light Sleep", "4h 45m", 60, Colors.purpleAccent),
            _buildSleepStat("Awake", "30m", 10, Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildSleepStat(String label, String value, int percent, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: AppTextStyles.headlineMedium.copyWith(fontSize: 16)),
              Text(value, style: AppTextStyles.bodyMedium),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: percent / 100,
            backgroundColor: Colors.black,
            color: color,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
