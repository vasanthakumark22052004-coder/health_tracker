import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_tracker/core/theme/theme.dart';
import 'package:health_tracker/core/widgets/summary_card.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:health_tracker/features/activity/screens/activity_details_screen.dart';
import 'package:health_tracker/features/heart_rate/screens/heart_rate_screen.dart';
import 'package:health_tracker/features/sleep/screens/sleep_screen.dart';
import 'package:health_tracker/features/water/screens/water_screen.dart';
import 'package:health_tracker/providers/health_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProvider);
    final waterState = ref.watch(waterProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              userAsync.when(
                data: (user) => _buildHeader(user.name, user.avatarUrl),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Text('Error: $err'),
              ),
              const SizedBox(height: 30),
              _buildMainProgress(),
              const SizedBox(height: 30),
              _buildSummaryGrid(context, waterState.currentIntakeMl),
              const SizedBox(height: 30),
              _buildQuickActions(context, ref),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(String name, String avatarUrl) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello, $name 👋",
              style: AppTextStyles.headlineMedium,
            ),
            Text(
              "Keep moving towards your goal!",
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            image: DecorationImage(
              image: NetworkImage(avatarUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMainProgress() {
    return Center(
      child: CircularPercentIndicator(
        radius: 120.0,
        lineWidth: 18.0,
        percent: 0.75,
        animation: true,
        center: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FaIcon(FontAwesomeIcons.shoePrints,
                color: AppColors.primary, size: 30),
            const SizedBox(height: 8),
            Text(
              "7,543",
              style: AppTextStyles.headlineLarge.copyWith(fontSize: 40),
            ),
            Text(
              "Steps Today",
              style: AppTextStyles.bodyMedium,
            ),
            Text(
              "Goal: 10,000",
              style: AppTextStyles.bodyMedium
                  .copyWith(color: Colors.grey.shade600),
            ),
          ],
        ),
        circularStrokeCap: CircularStrokeCap.round,
        backgroundColor: AppColors.surface,
        progressColor: AppColors.primary,
        footer: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMiniStat("Active", "45 min", Colors.orange),
              _buildMiniStat("Calories", "860 kcal", Colors.red),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(value,
            style: AppTextStyles.headlineMedium
                .copyWith(fontSize: 18, color: color)),
        Text(label, style: AppTextStyles.bodyMedium),
      ],
    );
  }

  Widget _buildSummaryGrid(BuildContext context, int waterLevel) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        SummaryCard(
          title: "Distance",
          value: "5.2",
          unit: "km",
          icon: FontAwesomeIcons.route,
          iconColor: Colors.blueAccent,
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const ActivityDetailsScreen())),
        ),
        SummaryCard(
          title: "Heart Rate",
          value: "98",
          unit: "bpm",
          icon: FontAwesomeIcons.heartPulse,
          iconColor: Colors.redAccent,
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const HeartRateScreen())),
        ),
        SummaryCard(
          title: "Water",
          value: (waterLevel / 1000).toStringAsFixed(1),
          unit: "L",
          icon: FontAwesomeIcons.droplet,
          iconColor: Colors.blue,
          onTap: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const WaterScreen())),
        ),
        SummaryCard(
          title: "Sleep",
          value: "7.5",
          unit: "hr",
          icon: FontAwesomeIcons.moon,
          iconColor: Colors.deepPurpleAccent,
          onTap: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const SleepScreen())),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Quick Actions",
            style: AppTextStyles.headlineMedium.copyWith(fontSize: 20)),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
                child: _buildActionButton(
                    "Add Water", FontAwesomeIcons.glassWater, Colors.blue, () {
              // Quick add 250ml
              final current = ref.read(waterProvider);
              ref.read(waterProvider.notifier).state = current.copyWith(
                currentIntakeMl: current.currentIntakeMl + 250,
              );
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Added 250ml water")));
            })),
            const SizedBox(width: 16),
            Expanded(
                child: _buildActionButton("Workout", FontAwesomeIcons.dumbbell,
                    Colors.orange, () {})),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
      String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, color: color, size: 18),
            const SizedBox(width: 10),
            Text(label,
                style: AppTextStyles.bodyMedium
                    .copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
