import 'dart:math';
import 'package:health_tracker/models/health_models.dart';

class MockDataService {
  UserModel _currentUser = UserModel(
    id: '1',
    name: 'Guest',
    email: 'guest@example.com',
    avatarUrl: 'https://i.pravatar.cc/150?img=12',
    age: 24,
    weight: 72.0,
    height: 178.0,
  );

  Future<UserModel> getUser() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _currentUser;
  }

  void updateUser(UserModel user) {
    _currentUser = user;
  }

  Future<List<ActivityModel>> getRecentActivities() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      ActivityModel(
          id: '1',
          type: 'Walking',
          value: 5.2,
          unit: 'km',
          durationMinutes: 45,
          caloriesBurned: 320,
          timestamp: DateTime.now().subtract(const Duration(hours: 2))),
      ActivityModel(
          id: '2',
          type: 'Cycling',
          value: 12.5,
          unit: 'km',
          durationMinutes: 30,
          caloriesBurned: 450,
          timestamp: DateTime.now().subtract(const Duration(hours: 5))),
      ActivityModel(
          id: '3',
          type: 'Running',
          value: 3.1,
          unit: 'km',
          durationMinutes: 20,
          caloriesBurned: 280,
          timestamp: DateTime.now().subtract(const Duration(days: 1))),
    ];
  }

  Future<HeartRateModel> getHeartRateData() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final random = Random();
    return HeartRateModel(
      currentBpm: 70 + random.nextInt(30),
      minBpm: 60,
      maxBpm: 120,
      avgBpm: 75,
      history: List.generate(24, (_) => 60 + random.nextInt(40)),
    );
  }

  Future<WaterModel> getWaterData() async {
    return WaterModel(currentIntakeMl: 1250, goalMl: 2500);
  }

  Future<SleepModel> getSleepData() async {
    return SleepModel(
      duration: const Duration(hours: 7, minutes: 30),
      deepSleepPercentage: 0.30,
      lightSleepPercentage: 0.60,
      awakePercentage: 0.10,
    );
  }
}
