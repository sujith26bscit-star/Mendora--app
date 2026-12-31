import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/repair_models.dart';
import '../../widgets/repair_card.dart';

class GuidesScreen extends StatefulWidget {
  final List<RepairRecommendation> recommendations;
  final ValueChanged<RepairRecommendation> onSelectRecommendation;

  const GuidesScreen({
    super.key,
    required this.recommendations,
    required this.onSelectRecommendation,
  });

  @override
  State<GuidesScreen> createState() => _GuidesScreenState();
}

class _GuidesScreenState extends State<GuidesScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? widget.recommendations
        : widget.recommendations
            .where((rec) => rec.category == _selectedCategory)
            .toList();

    return Column(
      children: [
        SizedBox(
          height: 56,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            scrollDirection: Axis.horizontal,
            itemCount: AppConstants.categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = AppConstants.categories[index];
              final isSelected = category == _selectedCategory;
              return ChoiceChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (_) {
                  setState(() => _selectedCategory = category);
                },
              );
            },
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? const Center(
                  child: Text('No guides found for this category.'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final rec = filtered[index];
                    return RepairCard(
                      recommendation: rec,
                      onTap: () => widget.onSelectRecommendation(rec),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
