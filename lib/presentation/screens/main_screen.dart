import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import 'analytics_screen.dart';
import 'home_screen.dart';
import 'motivation_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    const HomeScreen(),
    const AnalyticsScreen(),
    const MotivationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primary.withValues(alpha: 0.2),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined), 
            selectedIcon: Icon(Icons.home, color: AppColors.primary),
            label: 'Home'
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined), 
            selectedIcon: Icon(Icons.bar_chart, color: AppColors.primary),
            label: 'Analytics'
          ),
          NavigationDestination(
            icon: Icon(Icons.lightbulb_outline), 
            selectedIcon: Icon(Icons.lightbulb, color: AppColors.primary),
            label: 'Motivation'
          ),
        ],
      ),
    );
  }
}
