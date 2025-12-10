// Full model code
import 'package:hive/hive.dart';

class DailyHealthLog {
  DateTime date;
  int steps;
  int waterIntake;
  double sleepHours;
  int calories;
  double weight;

  DailyHealthLog({
    required this.date,
    this.steps = 0,
    this.waterIntake = 0,
    this.sleepHours = 0,
    this.calories = 0,
    this.weight = 0,
  });
}

class DailyHealthLogAdapter extends TypeAdapter<DailyHealthLog> {
  @override
  final int typeId = 0;

  @override
  DailyHealthLog read(BinaryReader reader) {
    final map = reader.readMap().cast<String, dynamic>();
    return DailyHealthLog(
      date: DateTime.parse(map['date']),
      steps: map['steps'],
      waterIntake: map['waterIntake'],
      sleepHours: (map['sleepHours'] as num).toDouble(),
      calories: map['calories'],
      weight: (map['weight'] as num).toDouble(),
    );
  }

  @override
  void write(BinaryWriter writer, DailyHealthLog obj) {
    writer.writeMap({
      'date': obj.date.toIso8601String(),
      'steps': obj.steps,
      'waterIntake': obj.waterIntake,
      'sleepHours': obj.sleepHours,
      'calories': obj.calories,
      'weight': obj.weight,
    });
  }
}
