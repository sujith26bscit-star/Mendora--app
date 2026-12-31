import 'package:cloud_firestore/cloud_firestore.dart';

class LearningTrackerService {
  LearningTrackerService._();

  static final LearningTrackerService instance = LearningTrackerService._();

  final Map<String, Set<String>> _completedTopicsByUser = {};

  Set<String> getCompletedTopics(String userId) {
    return Set<String>.from(_completedTopicsByUser[userId] ?? const {});
  }

  int getTotalCompletedAcrossUsers() {
    return _completedTopicsByUser.values.fold<int>(
      0,
      (sum, topics) => sum + topics.length,
    );
  }

  int getActiveLearnerCount() {
    return _completedTopicsByUser.values.where((t) => t.isNotEmpty).length;
  }

  Future<void> toggleTopic({
    required String userId,
    required String topicId,
  }) async {
    final topics = _completedTopicsByUser.putIfAbsent(userId, () => <String>{});
    if (topics.contains(topicId)) {
      topics.remove(topicId);
    } else {
      topics.add(topicId);
    }

    try {
      await FirebaseFirestore.instance
          .collection('learning_progress')
          .doc(userId)
          .set({
        'userId': userId,
        'completedTopicIds': topics.toList(),
        'completedCount': topics.length,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (_) {
      // Keep local tracking working when Firebase is unavailable.
    }
  }
}
