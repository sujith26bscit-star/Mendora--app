import '../../models/repair_models.dart';

class SampleRepairs {
  SampleRepairs._();

  static const List<RepairRecommendation> recommendations = [
    RepairRecommendation(
      id: 'rec-1',
      title: 'Fix a Leaky Kitchen Faucet',
      category: 'Plumbing',
      summary: 'Replace a worn-out washer or O-ring to stop steady dripping.',
      difficulty: RepairDifficulty.easy,
      estimatedMinutes: 30,
      steps: [
        'Turn off the water supply valve under the sink.',
        'Plug the drain so small parts cannot fall in.',
        'Remove the faucet handle and unscrew the packing nut.',
        'Replace the worn washer or O-ring and reassemble.',
        'Turn the water supply back on and check for leaks.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-2',
      title: 'Reset a Tripped Circuit Breaker',
      category: 'Electrical',
      summary: 'Safely restore power when a room loses electricity.',
      difficulty: RepairDifficulty.easy,
      estimatedMinutes: 10,
      steps: [
        'Unplug high-draw appliances on the affected circuit.',
        'Locate the breaker panel and find the tripped switch.',
        'Switch it firmly to OFF, then back to ON.',
        'Reconnect devices one at a time.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-3',
      title: 'Patch a Small Drywall Hole',
      category: 'Home',
      summary: 'Restore smooth walls using a patch kit and joint compound.',
      difficulty: RepairDifficulty.moderate,
      estimatedMinutes: 45,
      steps: [
        'Clean loose debris around the hole.',
        'Apply a self-adhesive mesh patch over the opening.',
        'Spread thin layers of joint compound with a putty knife.',
        'Let dry completely, then sand smooth and paint.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-4',
      title: 'Clean Refrigerator Coils',
      category: 'Appliances',
      summary: 'Improve cooling efficiency and reduce energy usage.',
      difficulty: RepairDifficulty.easy,
      estimatedMinutes: 25,
      steps: [
        'Unplug the refrigerator before starting.',
        'Locate the condenser coils behind or beneath the unit.',
        'Use a coil brush and vacuum to remove built-up dust.',
        'Plug the refrigerator back in.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-5',
      title: 'Replace a Slow Laptop Fan',
      category: 'Electronics',
      summary: 'Reduce overheating and fan noise with a clean replacement.',
      difficulty: RepairDifficulty.advanced,
      estimatedMinutes: 60,
      steps: [
        'Power off the laptop, unplug it, and ground yourself.',
        'Remove the bottom panel screws carefully.',
        'Disconnect the fan cable and unscrew the old fan.',
        'Install the replacement fan and reconnect the cable.',
        'Reassemble the panel and verify cooling performance.',
      ],
    ),
  ];

  static List<RepairTask> initialTasks() {
    final now = DateTime.now();
    return [
      RepairTask(
        id: 'task-1',
        title: 'Tighten loose cabinet hinge in kitchen',
        category: 'Home',
        isCompleted: true,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      RepairTask(
        id: 'task-2',
        title: 'Inspect bathroom sink P-trap for drips',
        category: 'Plumbing',
        isCompleted: false,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      RepairTask(
        id: 'task-3',
        title: 'Vacuum refrigerator condenser coils',
        category: 'Appliances',
        isCompleted: false,
        createdAt: now,
      ),
    ];
  }
}
