import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_theme.dart';
import '../../data/services/storage_service.dart';
import '../../logic/providers/habit_provider.dart';
import '../widgets/habit_item.dart';
import 'add_habit_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userName = StorageService.userName ?? 'User';
    
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AddHabitScreen()));
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(
                         "Hello, $userName",
                         style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                           fontWeight: FontWeight.bold,
                           color: AppColors.onBackground,
                         ),
                       ),
                       Text(
                         "Ready to build some habits?",
                         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                           color: AppColors.onSurface,
                         ),
                       ),
                     ],
                   ),
                   CircleAvatar(
                     backgroundColor: AppColors.surface,
                     child: Icon(Icons.person, color: AppColors.primary),
                   )
                 ],
               ),
               const SizedBox(height: 32),
               Expanded(
                 child: Consumer<HabitProvider>(
                   builder: (context, provider, child) {
                     if (provider.habits.isEmpty) {
                       return Center(
                         child: Column(
                           mainAxisSize: MainAxisSize.min,
                           children: [
                             Icon(Icons.list_alt, size: 64, color: AppColors.onSurface.withValues(alpha: 0.5)),
                             const SizedBox(height: 16),
                             Text(
                               "No habits yet. Add one!",
                               style: TextStyle(color: AppColors.onSurface),
                             ),
                           ],
                         ),
                       );
                     }
                     
                     return ListView.builder(
                       itemCount: provider.habits.length,
                       itemBuilder: (context, index) {
                         // Reverse order to show newest first? Or keeps order.
                         final habit = provider.habits[index];
                         return HabitItem(
                           habit: habit,
                           isCompletedToday: provider.isHabitCompletedToday(habit),
                           streak: provider.getStreak(habit),
                           onToggle: () => provider.toggleHabitCompletion(habit),
                         );
                       },
                     );
                   },
                 ),
               ),
            ],
          ),
        ),
      ),
    );
  }
}
