import 'package:hive/hive.dart';

class HiveBoxes {
  static const String dailyBox = 'dailyHealthBox';
  static Future<Box> openDailyBox() async {
    return await Hive.openBox(dailyBox);
  }
}
