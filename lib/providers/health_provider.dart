// Full provider code
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/daily_health_log.dart';
import '../utils/hive_boxes.dart';

class HealthProvider extends ChangeNotifier {
  Box? _box;
  List<DailyHealthLog> _logs = [];

  List<DailyHealthLog> get logs => _logs;

  Future<void> init() async {
    _box = await HiveBoxes.openDailyBox();
    _logs = _box!.values.map((e) {
      final map = e as Map;
      return DailyHealthLog(
        date: DateTime.parse(map['date']),
        steps: map['steps'],
        waterIntake: map['waterIntake'],
        sleepHours: (map['sleepHours'] as num).toDouble(),
        calories: map['calories'],
        weight: (map['weight'] as num).toDouble(),
      );
    }).toList();
    notifyListeners();
  }

  DailyHealthLog? getLogForDate(DateTime date) {
    final d = DateTime(date.year, date.month, date.day);
    try {
      return _logs.firstWhere((log) =>
          log.date.year == d.year &&
          log.date.month == d.month &&
          log.date.day == d.day);
    } catch (_) {
      return null;
    }
  }

  Future<void> addOrUpdateLog(DailyHealthLog log) async {
    final exist = getLogForDate(log.date);
    if (exist != null) {
      final idx = _logs.indexOf(exist);
      _logs[idx] = log;
      await _box!.put(idx, {
        'date': log.date.toIso8601String(),
        'steps': log.steps,
        'waterIntake': log.waterIntake,
        'sleepHours': log.sleepHours,
        'calories': log.calories,
        'weight': log.weight
      });
    } else {
      _logs.add(log);
      await _box!.add({
        'date': log.date.toIso8601String(),
        'steps': log.steps,
        'waterIntake': log.waterIntake,
        'sleepHours': log.sleepHours,
        'calories': log.calories,
        'weight': log.weight
      });
    }
    notifyListeners();
  }

  Future<void> deleteLog(DateTime date) async {
    final exist = getLogForDate(date);
    if (exist != null) {
      final idx = _logs.indexOf(exist);
      _logs.removeAt(idx);
      await _box!.deleteAt(idx);
      notifyListeners();
    }
  }

  void resetAll() async {
    await _box!.clear();
    _logs.clear();
    notifyListeners();
  }
}
