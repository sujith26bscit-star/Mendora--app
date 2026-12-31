import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../services/learning_tracker_service.dart';

class _TutorialModule {
  final String id;
  final String title;
  final String category;
  final String duration;
  final String level;
  final IconData icon;
  final List<String> keyPoints;

  const _TutorialModule({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.level,
    required this.icon,
    required this.keyPoints,
  });
}

class TutorialsScreen extends StatefulWidget {
  const TutorialsScreen({super.key});

  @override
  State<TutorialsScreen> createState() => _TutorialsScreenState();
}

class _TutorialsScreenState extends State<TutorialsScreen> {
  static const String _currentUserId = 'current-user';
  final LearningTrackerService _tracker = LearningTrackerService.instance;
  late Set<String> _completedIds;

  @override
  void initState() {
    super.initState();
    _completedIds = _tracker.getCompletedTopics(_currentUserId);
  }

  static const List<_TutorialModule> _modules = [
    _TutorialModule(
      id: 'tut-1',
      title: 'Smartphone Battery & Charging Care',
      category: 'Mobile',
      duration: '5 min read',
      level: 'Beginner',
      icon: Icons.smartphone_rounded,
      keyPoints: [
        'Keep charge levels between 20% and 80% for longer battery lifespan.',
        'Clean charging ports gently with a wooden toothpick or compressed air.',
        'Avoid using damaged or uncertified fast-charging cables.',
      ],
    ),
    _TutorialModule(
      id: 'tut-2',
      title: 'Laptop Thermal & Dust Maintenance',
      category: 'Laptop',
      duration: '7 min read',
      level: 'Intermediate',
      icon: Icons.laptop_mac_rounded,
      keyPoints: [
        'Use a firm flat surface so intake vents stay unobstructed.',
        'Blow out fan dust every 6 months with short bursts of air.',
        'Monitor CPU temperatures when fan noise stays unusually high.',
      ],
    ),
    _TutorialModule(
      id: 'tut-3',
      title: 'Home Electrical Safety Essentials',
      category: 'Electrical',
      duration: '6 min read',
      level: 'Beginner',
      icon: Icons.bolt_rounded,
      keyPoints: [
        'Always turn off the breaker before inspecting outlets or switches.',
        'Use a non-contact voltage tester to confirm power is off.',
        'Never overload power strips with high-wattage heaters or irons.',
      ],
    ),
    _TutorialModule(
      id: 'tut-4',
      title: 'Stopping Common Household Leaks',
      category: 'Plumbing',
      duration: '8 min read',
      level: 'Beginner',
      icon: Icons.plumbing_rounded,
      keyPoints: [
        'Know the location of your main water shutoff valve.',
        'Replace worn rubber washers before replacing entire faucets.',
        'Use plumber tape clockwise on threaded pipe joints.',
      ],
    ),
    _TutorialModule(
      id: 'tut-5',
      title: 'Essential Monthly Vehicle Checks',
      category: 'Vehicle',
      duration: '6 min read',
      level: 'Beginner',
      icon: Icons.directions_car_rounded,
      keyPoints: [
        'Check tire pressure and tread depth once a month.',
        'Inspect engine oil, coolant, and windshield washer levels.',
        'Test headlights, brake lights, and turn signals regularly.',
      ],
    ),
  ];

  void _openModule(_TutorialModule module) {
    final isDone = _completedIds.contains(module.id);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                module.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${module.category} • ${module.level} • ${module.duration}',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Key Takeaways',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              ...module.keyPoints.map(
                (point) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        size: 18,
                        color: AppTheme.primaryBlue,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          point,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () async {
                    await _tracker.toggleTopic(
                      userId: _currentUserId,
                      topicId: module.id,
                    );
                    if (!mounted) return;
                    setState(() {
                      _completedIds =
                          _tracker.getCompletedTopics(_currentUserId);
                    });
                    if (!context.mounted) return;
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    isDone ? Icons.replay_rounded : Icons.done_all_rounded,
                  ),
                  label: Text(
                    isDone ? 'Mark as Unread' : 'Complete Tutorial',
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = _completedIds.length / _modules.length;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Tutorials & Learning'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryBlueDark, AppTheme.accentBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Learning Progress',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_completedIds.length} of ${_modules.length} tutorials completed • ${_tracker.getActiveLearnerCount()} active learner${_tracker.getActiveLearnerCount() == 1 ? '' : 's'}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    color: Colors.white,
                    backgroundColor: Colors.white24,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ..._modules.map((module) {
            final isDone = _completedIds.contains(module.id);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isDone ? AppTheme.primaryBlue : AppTheme.softBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isDone ? Icons.check_rounded : module.icon,
                    color: isDone ? Colors.white : AppTheme.primaryBlue,
                  ),
                ),
                title: Text(
                  module.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  '${module.category} • ${module.level} • ${module.duration}',
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.primaryBlue,
                ),
                onTap: () => _openModule(module),
              ),
            );
          }),
        ],
      ),
    );
  }
}
