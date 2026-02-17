import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_theme.dart';
import 'data/services/storage_service.dart';
import 'logic/providers/habit_provider.dart';
import 'presentation/screens/main_screen.dart';
import 'presentation/screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HabitProvider()),
      ],
      child: MaterialApp(
        title: 'MicroMomentum',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: StorageService.isOnboardingCompleted 
            ? const MainScreen() 
            : const OnboardingScreen(),
      ),
    );
  }
}
