import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class MotivationScreen extends StatelessWidget {
  const MotivationScreen({super.key});

  final List<String> quotes = const [
    "Tiny habits. Massive transformation.",
    "Success is the product of daily habits.",
    "You do not rise to the level of your goals. You fall to the level of your systems.",
    "Be the designer of your world and not merely the consumer of it.",
    "Habits are the compound interest of self-improvement.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Motivation')),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: quotes.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
            ),
            child: Column(
              children: [
                const Icon(Icons.format_quote, color: AppColors.primary, size: 32),
                const SizedBox(height: 12),
                Text(
                  quotes[index],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
