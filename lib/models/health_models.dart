class UserModel {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final int age;
  final double weight;
  final double height;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.age,
    required this.weight,
    required this.height,
  });
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    int? age,
    double? weight,
    double? height,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
    );
  }
}

class ActivityModel {
  final String id;
  final String type; // Walk, Run, Cycle
  final double value; // steps or distance
  final String unit;
  final int durationMinutes;
  final int caloriesBurned;
  final DateTime timestamp;

  ActivityModel({
    required this.id,
    required this.type,
    required this.value,
    required this.unit,
    required this.durationMinutes,
    required this.caloriesBurned,
    required this.timestamp,
  });
}

class HeartRateModel {
  final int currentBpm;
  final int minBpm;
  final int maxBpm;
  final int avgBpm;
  final List<int> history; // For graph

  HeartRateModel({
    required this.currentBpm,
    required this.minBpm,
    required this.maxBpm,
    required this.avgBpm,
    required this.history,
  });
}

class SleepModel {
  final Duration duration;
  final double deepSleepPercentage;
  final double lightSleepPercentage;
  final double awakePercentage;

  SleepModel({
    required this.duration,
    required this.deepSleepPercentage,
    required this.lightSleepPercentage,
    required this.awakePercentage,
  });
}

class WaterModel {
  final int currentIntakeMl;
  final int goalMl;

  WaterModel({
    required this.currentIntakeMl,
    required this.goalMl,
  });

  WaterModel copyWith({
    int? currentIntakeMl,
    int? goalMl,
  }) {
    return WaterModel(
      currentIntakeMl: currentIntakeMl ?? this.currentIntakeMl,
      goalMl: goalMl ?? this.goalMl,
    );
  }
}

class DietModel {
  final int caloriesConsumed;
  final int calorieGoal;
  final int protein;
  final int carbs;
  final int fats;

  DietModel({
    required this.caloriesConsumed,
    required this.calorieGoal,
    required this.protein,
    required this.carbs,
    required this.fats,
  });
}
