import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_tracker/core/theme/theme.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class WaterScreen extends StatefulWidget {
  const WaterScreen({super.key});

  @override
  State<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {
  int _currentIntake = 1200;
  final int _goal = 2500;

  void _addWater(int amount) {
    setState(() {
      _currentIntake = (_currentIntake + amount).clamp(0, 5000);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Water Intake")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            FaIcon(FontAwesomeIcons.glassWater,
                size: 80, color: Colors.blueAccent),
            const SizedBox(height: 30),
            Text(
              "$_currentIntake ml",
              style: AppTextStyles.headlineLarge.copyWith(fontSize: 48),
            ),
            Text(
              "Goal: $_goal ml",
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 40),
            LinearPercentIndicator(
              lineHeight: 20.0,
              percent: (_currentIntake / _goal).clamp(0.0, 1.0),
              backgroundColor: AppColors.surface,
              progressColor: Colors.blueAccent,
              barRadius: const Radius.circular(10),
              animation: true,
            ),
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildAddButton(250),
                _buildAddButton(500),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddButton(int amount) {
    return ElevatedButton.icon(
      onPressed: () => _addWater(amount),
      icon: const FaIcon(FontAwesomeIcons.plus, size: 16),
      label: Text(
        "+$amount ml",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.surface,
        foregroundColor: Colors.blueAccent,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
