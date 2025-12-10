import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_tracker/core/theme/theme.dart';
import 'package:health_tracker/features/auth/screens/login_screen.dart';
import 'package:health_tracker/models/health_models.dart';
import 'package:health_tracker/providers/health_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: userAsync.when(
        data: (user) => SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildProfileHeader(context, ref, user),
              const SizedBox(height: 30),
              _buildSection("Health Goals"),
              _buildSettingsItem("Daily Steps", "10,000",
                  FontAwesomeIcons.shoePrints, Colors.blue),
              _buildSettingsItem("Water Intake", "2500 ml",
                  FontAwesomeIcons.bottleWater, Colors.cyan),
              _buildSettingsItem("Sleep Goal", "8 Hours", FontAwesomeIcons.moon,
                  Colors.deepPurple),
              _buildSettingsItem("Calories", "2200 kcal", FontAwesomeIcons.fire,
                  Colors.orange),
              const SizedBox(height: 30),
              _buildSection("Connected Devices"),
              _buildSettingsItem("Apple Health", "Connected",
                  FontAwesomeIcons.apple, Colors.white),
              _buildSettingsItem(
                  "Fitbit", "Connect", FontAwesomeIcons.stopwatch, Colors.teal,
                  isConnected: false),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Log Out"),
                ),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
      ),
    );
  }

  Widget _buildProfileHeader(
      BuildContext context, WidgetRef ref, UserModel user) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(user.avatarUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: () => _showEditProfileDialog(context, ref, user),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, size: 16, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(user.name, style: AppTextStyles.headlineMedium),
        Text(user.email,
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey)),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStatChip("${user.age} yrs", "Age"),
            Container(
                width: 1,
                height: 20,
                color: Colors.grey.shade800,
                margin: const EdgeInsets.symmetric(horizontal: 16)),
            _buildStatChip("${user.weight.toInt()} kg", "Weight"),
            Container(
                width: 1,
                height: 20,
                color: Colors.grey.shade800,
                margin: const EdgeInsets.symmetric(horizontal: 16)),
            _buildStatChip("${user.height.toInt()} cm", "Height"),
          ],
        )
      ],
    );
  }

  Widget _buildStatChip(String value, String label) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.headlineMedium.copyWith(fontSize: 18)),
        Text(label, style: AppTextStyles.bodyMedium.copyWith(fontSize: 12)),
      ],
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title,
            style: AppTextStyles.headlineMedium
                .copyWith(fontSize: 18, color: AppColors.primary)),
      ),
    );
  }

  Widget _buildSettingsItem(
      String title, String value, IconData icon, Color color,
      {bool isConnected = true}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: FaIcon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(title, style: AppTextStyles.bodyLarge),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isConnected ? Colors.white : AppColors.primary,
              fontWeight: isConnected ? FontWeight.normal : FontWeight.bold,
            ),
          ),
          if (!isConnected) ...[
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios,
                size: 14, color: AppColors.primary),
          ]
        ],
      ),
    );
  }

  void _showEditProfileDialog(
      BuildContext context, WidgetRef ref, UserModel user) {
    final nameController = TextEditingController(text: user.name);
    final ageController = TextEditingController(text: user.age.toString());
    final weightController =
        TextEditingController(text: user.weight.toInt().toString());
    final heightController =
        TextEditingController(text: user.height.toInt().toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title:
            const Text("Edit Profile", style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(labelText: "Age"),
              ),
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(labelText: "Weight (kg)"),
              ),
              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(labelText: "Height (cm)"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              final updatedUser = user.copyWith(
                name: nameController.text,
                age: int.tryParse(ageController.text),
                weight: double.tryParse(weightController.text),
                height: double.tryParse(heightController.text),
              );
              ref.read(userProvider.notifier).updateUser(updatedUser);
              Navigator.pop(context);
            },
            child:
                const Text("Save", style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}
