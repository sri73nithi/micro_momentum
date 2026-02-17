import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../data/models/habit.dart';

class HabitItem extends StatelessWidget {
  final Habit habit;
  final bool isCompletedToday;
  final int streak;
  final VoidCallback onToggle;

  const HabitItem({
    super.key,
    required this.habit,
    required this.isCompletedToday,
    required this.streak,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final color = Color(habit.color);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: isCompletedToday ? Border.all(color: color.withValues(alpha: 0.5), width: 1) : null,
      ),
      child: Row(
        children: [
          // Checkbox (Custom)
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isCompletedToday ? color : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompletedToday ? color : Colors.grey,
                  width: 2,
                ),
              ),
              child: isCompletedToday 
                ? const Icon(Icons.check, size: 18, color: Colors.white)
                : null,
            ),
          ),
          const SizedBox(width: 16),
          
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  habit.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    decoration: isCompletedToday ? TextDecoration.lineThrough : null,
                    color: isCompletedToday ? AppColors.onSurface : AppColors.onBackground,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (streak > 0) ...[
                      const Icon(Icons.local_fire_department, size: 14, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        "$streak day streak",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      habit.category,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
