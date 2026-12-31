import '../../models/repair_models.dart';

class SampleRepairs {
  SampleRepairs._();

  static const List<String> locations = [
    'All Locations',
    'Coimbatore',
    'Chennai',
    'Bengaluru',
    'Kochi',
  ];

  static const List<RepairRecommendation> recommendations = [
    RepairRecommendation(
      id: 'rec-mobile-1',
      title: 'Fix Fast Battery Drain on Phone',
      category: 'Mobile',
      summary:
          'Optimize background apps, screen brightness, and battery health settings.',
      difficulty: RepairDifficulty.easy,
      estimatedMinutes: 15,
      city: 'Coimbatore',
      distanceKm: 1.4,
      steps: [
        'Open Settings and inspect Battery Usage by app.',
        'Restrict background activity for high-drain apps.',
        'Disable unused Bluetooth, NFC, or location services.',
        'Enable adaptive brightness and lower screen timeout.',
        'Restart the phone and monitor battery performance.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-laptop-1',
      title: 'Replace a Noisy Laptop Cooling Fan',
      category: 'Laptop',
      summary: 'Reduce overheating and fan noise with a clean replacement.',
      difficulty: RepairDifficulty.advanced,
      estimatedMinutes: 60,
      city: 'Bengaluru',
      distanceKm: 2.8,
      steps: [
        'Power off the laptop, unplug it, and ground yourself.',
        'Remove the bottom panel screws carefully.',
        'Disconnect the fan cable and unscrew the old fan.',
        'Install the replacement fan and reconnect the cable.',
        'Reassemble the panel and verify cooling performance.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-electrical-1',
      title: 'Reset a Tripped Circuit Breaker',
      category: 'Electrical',
      summary: 'Safely restore power when a room loses electricity.',
      difficulty: RepairDifficulty.easy,
      estimatedMinutes: 10,
      city: 'Coimbatore',
      distanceKm: 3.1,
      steps: [
        'Unplug high-draw appliances on the affected circuit.',
        'Locate the breaker panel and find the tripped switch.',
        'Switch it firmly to OFF, then back to ON.',
        'Reconnect devices one at a time.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-plumbing-1',
      title: 'Fix a Leaky Kitchen Faucet',
      category: 'Plumbing',
      summary: 'Replace a worn-out washer or O-ring to stop steady dripping.',
      difficulty: RepairDifficulty.easy,
      estimatedMinutes: 30,
      city: 'Chennai',
      distanceKm: 1.9,
      steps: [
        'Turn off the water supply valve under the sink.',
        'Plug the drain so small parts cannot fall in.',
        'Remove the faucet handle and unscrew the packing nut.',
        'Replace the worn washer or O-ring and reassemble.',
        'Turn the water supply back on and check for leaks.',
      ],
    ),
    RepairRecommendation(
      id: 'rec-vehicle-1',
      title: 'Check and Inflate Car Tires',
      category: 'Vehicle',
      summary:
          'Maintain safe tire pressure for better grip and fuel efficiency.',
      difficulty: RepairDifficulty.easy,
      estimatedMinutes: 20,
      city: 'Kochi',
      distanceKm: 2.2,
      steps: [
        'Check the recommended PSI on the driver door jamb sticker.',
        'Unscrew the valve cap on each tire.',
        'Measure pressure with a tire gauge while tires are cool.',
        'Add or release air to match the recommended PSI.',
        'Replace all valve caps securely.',
      ],
    ),
  ];

  static List<RepairTask> initialTasks() {
    final now = DateTime.now();
    return [
      RepairTask(
        id: 'task-1',
        title: 'Clean laptop air vents and keyboard',
        category: 'Laptop',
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
        title: 'Check tire pressure before weekend trip',
        category: 'Vehicle',
        isCompleted: false,
        createdAt: now,
      ),
    ];
  }
}
