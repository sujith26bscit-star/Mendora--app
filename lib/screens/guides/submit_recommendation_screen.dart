import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../models/repair_models.dart';

class SubmitRecommendationScreen extends StatefulWidget {
  const SubmitRecommendationScreen({super.key});

  @override
  State<SubmitRecommendationScreen> createState() =>
      _SubmitRecommendationScreenState();
}

class _SubmitRecommendationScreenState
    extends State<SubmitRecommendationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _summaryController = TextEditingController();
  final _minutesController = TextEditingController(text: '25');
  final _stepsController = TextEditingController();

  String _selectedCategory = 'Mobile';
  RepairDifficulty _selectedDifficulty = RepairDifficulty.easy;

  List<String> get _categories =>
      AppConstants.categories.where((c) => c != 'All').toList();

  @override
  void dispose() {
    _titleController.dispose();
    _summaryController.dispose();
    _minutesController.dispose();
    _stepsController.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String label, String hint, IconData icon) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: AppTheme.primaryBlue),
      filled: true,
      fillColor: AppTheme.surfaceWhite,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.borderLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.borderLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.primaryBlue, width: 1.6),
      ),
    );
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final steps = _stepsController.text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    final recommendation = RepairRecommendation(
      id: 'rec-${DateTime.now().microsecondsSinceEpoch}',
      title: _titleController.text.trim(),
      category: _selectedCategory,
      summary: _summaryController.text.trim(),
      difficulty: _selectedDifficulty,
      estimatedMinutes: int.tryParse(_minutesController.text.trim()) ?? 20,
      steps: steps,
    );

    Navigator.of(context).pop(recommendation);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Submit Repair Guide'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _decoration(
                    'Repair Title',
                    'e.g., Fix loose charging port',
                    Icons.title_rounded,
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Title is required' : null,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: _decoration(
                    'Category',
                    'Choose category',
                    Icons.category_outlined,
                  ),
                  items: _categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedCategory = value);
                    }
                  },
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<RepairDifficulty>(
                        value: _selectedDifficulty,
                        decoration: _decoration(
                          'Difficulty',
                          'Level',
                          Icons.speed_rounded,
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: RepairDifficulty.easy,
                            child: Text('Easy'),
                          ),
                          DropdownMenuItem(
                            value: RepairDifficulty.moderate,
                            child: Text('Moderate'),
                          ),
                          DropdownMenuItem(
                            value: RepairDifficulty.advanced,
                            child: Text('Advanced'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedDifficulty = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _minutesController,
                        keyboardType: TextInputType.number,
                        decoration: _decoration(
                          'Est. Minutes',
                          '25',
                          Icons.schedule_outlined,
                        ),
                        validator: (v) {
                          final num = int.tryParse(v?.trim() ?? '');
                          if (num == null || num <= 0) return 'Enter > 0';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _summaryController,
                  maxLines: 2,
                  decoration: _decoration(
                    'Short Summary',
                    'Briefly explain the issue and fix',
                    Icons.short_text_rounded,
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Summary is required' : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _stepsController,
                  maxLines: 5,
                  decoration: _decoration(
                    'Steps (one per line)',
                    'Turn off power\nRemove cover\nReplace part',
                    Icons.format_list_numbered_rounded,
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Add at least 1 step' : null,
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.publish_rounded),
                  label: const Text('Submit Recommendation'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
