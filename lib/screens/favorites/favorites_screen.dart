import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/repair_models.dart';
import '../../widgets/repair_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<RepairRecommendation> favorites;
  final ValueChanged<RepairRecommendation> onSelectRecommendation;
  final ValueChanged<String> onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.onSelectRecommendation,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.favorite_border_rounded,
                size: 56,
                color: AppTheme.textSecondary,
              ),
              SizedBox(height: 12),
              Text(
                'No Saved Recommendations Yet',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Tap the heart icon on any repair guide to save it here for quick access.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final rec = favorites[index];
        return RepairCard(
          recommendation: rec,
          isFavorite: true,
          onToggleFavorite: () => onToggleFavorite(rec.id),
          onTap: () => onSelectRecommendation(rec),
        );
      },
    );
  }
}
