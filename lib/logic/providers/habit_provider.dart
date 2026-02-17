import 'package:flutter/foundation.dart';
import '../../data/models/habit.dart';
import '../../data/services/storage_service.dart';

class HabitProvider extends ChangeNotifier {
  List<Habit> _habits = [];
  
  List<Habit> get habits => _habits;
  
  HabitProvider() {
    loadHabits();
  }

  void loadHabits() {
    _habits = StorageService.habitBox.values.toList();
    notifyListeners(); // Sort by created time or priority if needed
  }

  Future<void> addHabit(Habit habit) async {
    await StorageService.habitBox.add(habit); // Hive handles ID if using auto-increment, but we used String id
    // Since we extended HiveObject, we can also just put it.
    // If id is key: await StorageService.habitBox.put(habit.id, habit);
    // For now, let's just add to box. But retrieving values.toList() might be random order.
    // Better to use put with id.
    await StorageService.habitBox.put(habit.id, habit);
    loadHabits();
  }

  Future<void> updateHabit(Habit habit) async {
    await habit.save();
    loadHabits();
  }

  Future<void> deleteHabit(Habit habit) async {
    await habit.delete();
    loadHabits();
  }

  bool isHabitCompletedToday(Habit habit) {
    final today = DateTime.now();
    return habit.completedDates.any((date) => 
      date.year == today.year && 
      date.month == today.month && 
      date.day == today.day
    );
  }

  Future<void> toggleHabitCompletion(Habit habit) async {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    
    // Check if simple date exists
    final index = habit.completedDates.indexWhere((date) => 
       date.year == today.year && 
       date.month == today.month && 
       date.day == today.day
    );

    if (index != -1) {
      habit.completedDates.removeAt(index);
    } else {
      habit.completedDates.add(todayDate);
    }
    await habit.save();
    notifyListeners();
  }
  
  int getStreak(Habit habit) {
    int streak = 0;
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    
    // Sort dates desc
    List<DateTime> dates = List.from(habit.completedDates);
    dates.sort((a, b) => b.compareTo(a));
    
    if (dates.isEmpty) return 0;
    
    // Check if today is completed
    bool todayCompleted = dates.any((d) => d.isAtSameMomentAs(todayDate));
    
    DateTime currentCheck = todayCompleted ? todayDate : todayDate.subtract(const Duration(days: 1));
    
    for (var date in dates) {
       if (date.year == currentCheck.year && date.month == currentCheck.month && date.day == currentCheck.day) {
         streak++;
         currentCheck = currentCheck.subtract(const Duration(days: 1));
       } 
    }
    
    return streak;
  }
}
