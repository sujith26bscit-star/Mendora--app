import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../data/mock/sample_repairs.dart';
import '../models/repair_models.dart';
import '../services/repair_service.dart';
import 'favorites/favorites_screen.dart';
import 'guides/comments_sheet.dart';
import 'guides/guides_screen.dart';
import 'guides/submit_recommendation_screen.dart';
import 'home/home_screen.dart';
import 'notifications/notifications_screen.dart';
import 'profile/profile_screen.dart';
import 'tracker/tracker_screen.dart';
import 'tutorials/tutorials_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  late List<RepairTask> _tasks;
  final Set<String> _favoriteIds = {};
  final Map<String, List<RepairComment>> _commentsByRecId = {};
  final Map<String, int> _userRatingsByRecId = {};
  List<RepairRecommendation> _recommendations = SampleRepairs.recommendations;
  final RepairService _repairService = RepairService();

  @override
  void initState() {
    super.initState();
    _tasks = SampleRepairs.initialTasks();
    _loadRecommendations();
  }

  Future<void> _loadRecommendations() async {
    final items = await _repairService.fetchRecommendations();
    if (!mounted) return;
    setState(() => _recommendations = items);
  }

  Future<void> _openSubmitRecommendation() async {
    final created = await Navigator.of(context).push<RepairRecommendation>(
      MaterialPageRoute<RepairRecommendation>(
        builder: (_) => const SubmitRecommendationScreen(),
      ),
    );
    if (created == null) return;

    await _repairService.submitRecommendation(created);
    if (!mounted) return;
    setState(() {
      _recommendations = [created, ..._recommendations];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Repair recommendation submitted!')),
    );
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
  }

  void _toggleTask(String id) {
    setState(() {
      _tasks = _tasks
          .map((task) => task.id == id
              ? task.copyWith(isCompleted: !task.isCompleted)
              : task)
          .toList();
    });
  }

  void _deleteTask(String id) {
    setState(() {
      _tasks = _tasks.where((task) => task.id != id).toList();
    });
  }

  void _addTask(String title, String category) {
    setState(() {
      _tasks = [
        RepairTask(
          id: 'task-${DateTime.now().microsecondsSinceEpoch}',
          title: title,
          category: category,
          createdAt: DateTime.now(),
        ),
        ..._tasks,
      ];
    });
  }

  void _showRecommendationSheet(RepairRecommendation rec) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rec.title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                '${rec.category} • ${rec.difficultyLabel} • ${rec.estimatedMinutes} min • ★ ${rec.rating.toStringAsFixed(1)} (${rec.ratingCount})',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              StatefulBuilder(
                builder: (context, setSheetState) {
                  final currentRating = _userRatingsByRecId[rec.id] ?? 0;
                  return Row(
                    children: [
                      const Text(
                        'Rate this guide:',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      ...List.generate(5, (index) {
                        final starValue = index + 1;
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _userRatingsByRecId[rec.id] = starValue;
                            });
                            setSheetState(() {});
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Icon(
                              starValue <= currentRating
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              size: 22,
                              color: const Color(0xFFF59E0B),
                            ),
                          ),
                        );
                      }),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              ...rec.steps.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${entry.key + 1}. ',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Expanded(child: Text(entry.value)),
                        ],
                      ),
                    ),
                  ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        _addTask(rec.title, rec.category);
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Added to your repair tracker.'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_task),
                      label: const Text('Track Repair'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        showDragHandle: true,
                        builder: (_) => CommentsSheet(
                          recommendationTitle: rec.title,
                          initialComments: _commentsByRecId[rec.id] ??
                              [
                                RepairComment(
                                  id: 'seed-1',
                                  author: 'Karthik',
                                  text: 'Worked smoothly for me — took about ${rec.estimatedMinutes} min.',
                                  likes: 3,
                                  createdAt: DateTime.now(),
                                ),
                              ],
                          onCommentsChanged: (updated) {
                            setState(() {
                              _commentsByRecId[rec.id] = updated;
                            });
                          },
                        ),
                      );
                    },
                    icon: const Icon(Icons.comment_outlined, size: 18),
                    label: Text('${(_commentsByRecId[rec.id]?.length ?? 1)}'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _tasks.where((task) => task.isCompleted).length;

    final screens = [
      HomeScreen(
        recommendations: _recommendations,
        completedCount: completedCount,
        totalTasks: _tasks.length,
        onSelectRecommendation: _showRecommendationSheet,
      ),
      GuidesScreen(
        recommendations: _recommendations,
        onSelectRecommendation: _showRecommendationSheet,
      ),
      TrackerScreen(
        tasks: _tasks,
        onToggleTask: _toggleTask,
        onDeleteTask: _deleteTask,
      ),
      FavoritesScreen(
        favorites: _recommendations
            .where((rec) => _favoriteIds.contains(rec.id))
            .toList(),
        onSelectRecommendation: _showRecommendationSheet,
        onToggleFavorite: _toggleFavorite,
      ),
      ProfileScreen(
        completedCount: completedCount,
        totalTasks: _tasks.length,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.build_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              AppConstants.appName,
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Repair Tutorials',
            icon: const Icon(Icons.school_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TutorialsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: screens[_currentIndex],
      floatingActionButton: (_currentIndex == 0 || _currentIndex == 1)
          ? FloatingActionButton.extended(
              onPressed: _openSubmitRecommendation,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Guide'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Guides',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            selectedIcon: Icon(Icons.check_circle),
            label: 'Tracker',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
