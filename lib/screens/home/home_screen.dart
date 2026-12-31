import 'package:flutter/material.dart';
import '../../models/repair_models.dart';
import '../../widgets/repair_card.dart';

class HomeScreen extends StatelessWidget {
  final List<RepairRecommendation> recommendations;
  final int completedCount;
  final int totalTasks;
  final ValueChanged<RepairRecommendation> onSelectRecommendation;

  const HomeScreen({
    super.key,
    required this.recommendations,
    required this.completedCount,
    required this.totalTasks,
    required this.onSelectRecommendation,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = totalTasks == 0 ? 0.0 : completedCount / totalTasks;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: theme.colorScheme.primary,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Repair Progress',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$completedCount of $totalTasks tasks completed',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimary.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: progress,
                  borderRadius: BorderRadius.circular(8),
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                  minHeight: 8,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Recommended Repairs',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...recommendations.take(3).map(
              (rec) => RepairCard(
                recommendation: rec,
                onTap: () => onSelectRecommendation(rec),
              ),
            ),
      ],
    );
  }
}
