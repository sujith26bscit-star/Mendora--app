import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/mock/sample_repairs.dart';
import '../models/repair_models.dart';

class RepairService {
  RepairService({FirebaseFirestore? firestore}) : _firestore = firestore;

  final FirebaseFirestore? _firestore;

  FirebaseFirestore get _db => _firestore ?? FirebaseFirestore.instance;

  Future<List<RepairRecommendation>> fetchRecommendations() async {
    try {
      final snapshot = await _db.collection('repair_recommendations').get();
      if (snapshot.docs.isEmpty) {
        return SampleRepairs.recommendations;
      }
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return RepairRecommendation(
          id: doc.id,
          title: (data['title'] as String?) ?? 'Untitled Repair',
          category: (data['category'] as String?) ?? 'Mobile',
          summary: (data['summary'] as String?) ?? '',
          difficulty: _parseDifficulty(data['difficulty'] as String?),
          estimatedMinutes: (data['estimatedMinutes'] as num?)?.toInt() ?? 20,
          steps: List<String>.from(data['steps'] as List? ?? const []),
        );
      }).toList();
    } catch (_) {
      // Fallback gracefully to local sample data when Firebase is unavailable.
      return SampleRepairs.recommendations;
    }
  }

  Stream<List<RepairRecommendation>> watchRecommendations() {
    return _db.collection('repair_recommendations').snapshots().map((snapshot) {
      if (snapshot.docs.isEmpty) return SampleRepairs.recommendations;
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return RepairRecommendation(
          id: doc.id,
          title: (data['title'] as String?) ?? 'Untitled Repair',
          category: (data['category'] as String?) ?? 'Mobile',
          summary: (data['summary'] as String?) ?? '',
          difficulty: _parseDifficulty(data['difficulty'] as String?),
          estimatedMinutes: (data['estimatedMinutes'] as num?)?.toInt() ?? 20,
          steps: List<String>.from(data['steps'] as List? ?? const []),
        );
      }).toList();
    });
  }

  RepairDifficulty _parseDifficulty(String? value) {
    switch (value?.toLowerCase()) {
      case 'moderate':
        return RepairDifficulty.moderate;
      case 'advanced':
        return RepairDifficulty.advanced;
      default:
        return RepairDifficulty.easy;
    }
  }
}
