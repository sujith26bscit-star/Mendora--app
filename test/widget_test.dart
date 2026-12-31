import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mendora/core/constants/app_constants.dart';
import 'package:mendora/core/theme/app_theme.dart';
import 'package:mendora/data/mock/sample_repairs.dart';
import 'package:mendora/models/repair_models.dart';
import 'package:mendora/screens/main_shell.dart';
import 'package:mendora/services/learning_tracker_service.dart';

void main() {
  group('Mendora Models & Data', () {
    test('includes all 5 required repair categories', () {
      expect(
        AppConstants.categories,
        containsAll(['Mobile', 'Laptop', 'Electrical', 'Plumbing', 'Vehicle']),
      );
    });

    test('sample recommendations have valid steps, ratings, and locations', () {
      for (final rec in SampleRepairs.recommendations) {
        expect(rec.title.isNotEmpty, isTrue);
        expect(rec.steps.isNotEmpty, isTrue);
        expect(rec.estimatedMinutes, greaterThan(0));
        expect(rec.rating, inInclusiveRange(0.0, 5.0));
        expect(rec.city.isNotEmpty, isTrue);
      }
    });

    test('RepairTask copyWith toggles completion status', () {
      final task = RepairTask(
        id: 't1',
        title: 'Test task',
        category: 'Mobile',
        createdAt: DateTime(2026),
      );
      final completed = task.copyWith(isCompleted: true);
      expect(completed.isCompleted, isTrue);
      expect(completed.title, equals('Test task'));
    });

    test('RepairComment copyWith updates likes and replies', () {
      final comment = RepairComment(
        id: 'c1',
        author: 'Alex',
        text: 'Helpful guide!',
        createdAt: DateTime(2026),
      );
      final updated = comment.copyWith(
        likes: 1,
        isLiked: true,
        replies: [
          RepairReply(
            id: 'r1',
            author: 'Sam',
            text: 'Agreed!',
            createdAt: DateTime(2026),
          ),
        ],
      );
      expect(updated.likes, equals(1));
      expect(updated.isLiked, isTrue);
      expect(updated.replies.length, equals(1));
    });

    test('LearningTrackerService tracks completed topics per user', () async {
      final tracker = LearningTrackerService.instance;
      await tracker.toggleTopic(userId: 'u-test', topicId: 'tut-1');
      expect(tracker.getCompletedTopics('u-test'), contains('tut-1'));
      expect(tracker.getActiveLearnerCount(), greaterThanOrEqualTo(1));
    });
  });

  group('Mendora MainShell UI', () {
    testWidgets('renders all 5 bottom navigation destinations', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const MainShell(),
        ),
      );

      expect(find.text('Mendora'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Guides'), findsOneWidget);
      expect(find.text('Tracker'), findsOneWidget);
      expect(find.text('Saved'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });
  });
}
