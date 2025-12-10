import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_tracker/core/theme/theme.dart';
import 'package:health_tracker/features/activity/screens/activity_details_screen.dart';

import 'package:health_tracker/features/profile/screens/profile_screen.dart';
import 'package:health_tracker/features/reports/screens/reports_screen.dart';
import 'package:health_tracker/features/dashboard/screens/home_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ActivityDetailsScreen(),
    const ReportsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: AppColors.primary.withOpacity(0.2),
          labelTextStyle: MaterialStateProperty.all(
            AppTextStyles.bodyMedium.copyWith(fontSize: 12),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) =>
              setState(() => _currentIndex = index),
          backgroundColor: AppColors.surface,
          destinations: const [
            NavigationDestination(
              icon: FaIcon(FontAwesomeIcons.house, size: 20),
              label: 'Home',
            ),
            NavigationDestination(
              icon: FaIcon(FontAwesomeIcons.chartLine, size: 20),
              label: 'Activity',
            ),
            NavigationDestination(
              icon: FaIcon(FontAwesomeIcons.fileMedical, size: 20),
              label: 'Reports',
            ),
            NavigationDestination(
              icon: FaIcon(FontAwesomeIcons.user, size: 20),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
