import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants.dart';
import '../models/habit.dart';

class StorageService {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(HabitAdapter());
    await Hive.openBox<Habit>(AppConstants.habitBox);
    await Hive.openBox(AppConstants.userBox);
  }

  static Box<Habit> get habitBox => Hive.box<Habit>(AppConstants.habitBox);
  static Box get userBox => Hive.box(AppConstants.userBox);

  // User Preferences
  static String? get userName => userBox.get(AppConstants.kUserName);
  static Future<void> saveUserName(String name) async {
    await userBox.put(AppConstants.kUserName, name);
  }

  static bool get isOnboardingCompleted => userBox.get(AppConstants.kOnboardingCompleted, defaultValue: false);
  static Future<void> completeOnboarding() async {
    await userBox.put(AppConstants.kOnboardingCompleted, true);
  }

  static Future<void> saveCategories(List<String> categories) async {
    await userBox.put('categories', categories);
  }
  
  static List<String> get categories => userBox.get('categories', defaultValue: <String>[])?.cast<String>() ?? [];
}
