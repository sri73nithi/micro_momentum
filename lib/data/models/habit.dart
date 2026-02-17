import 'package:hive/hive.dart';

part 'habit.g.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final String frequency; // 'Daily', 'Weekly'

  @HiveField(4)
  final int color;

  @HiveField(5)
  final DateTime createdAt;

  @HiveField(6)
  List<DateTime> completedDates;

  Habit({
    required this.id,
    required this.name,
    required this.category,
    required this.frequency,
    required this.color,
    required this.createdAt,
    this.completedDates = const [],
  });
}
