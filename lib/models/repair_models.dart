enum RepairDifficulty { easy, moderate, advanced }

class RepairRecommendation {
  final String id;
  final String title;
  final String category;
  final String summary;
  final RepairDifficulty difficulty;
  final int estimatedMinutes;
  final List<String> steps;
  final String city;
  final double distanceKm;
  final double rating;
  final int ratingCount;

  const RepairRecommendation({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.difficulty,
    required this.estimatedMinutes,
    required this.steps,
    this.city = 'Nearby',
    this.distanceKm = 2.0,
    this.rating = 4.6,
    this.ratingCount = 12,
  });

  String get difficultyLabel {
    switch (difficulty) {
      case RepairDifficulty.easy:
        return 'Easy';
      case RepairDifficulty.moderate:
        return 'Moderate';
      case RepairDifficulty.advanced:
        return 'Advanced';
    }
  }
}

class RepairTask {
  final String id;
  final String title;
  final String category;
  final bool isCompleted;
  final DateTime createdAt;

  const RepairTask({
    required this.id,
    required this.title,
    required this.category,
    this.isCompleted = false,
    required this.createdAt,
  });

  RepairTask copyWith({
    String? id,
    String? title,
    String? category,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return RepairTask(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RepairReply {
  final String id;
  final String author;
  final String text;
  final DateTime createdAt;

  const RepairReply({
    required this.id,
    required this.author,
    required this.text,
    required this.createdAt,
  });
}

class RepairComment {
  final String id;
  final String author;
  final String text;
  final int likes;
  final bool isLiked;
  final List<RepairReply> replies;
  final DateTime createdAt;

  const RepairComment({
    required this.id,
    required this.author,
    required this.text,
    this.likes = 0,
    this.isLiked = false,
    this.replies = const [],
    required this.createdAt,
  });

  RepairComment copyWith({
    int? likes,
    bool? isLiked,
    List<RepairReply>? replies,
  }) {
    return RepairComment(
      id: id,
      author: author,
      text: text,
      likes: likes ?? this.likes,
      isLiked: isLiked ?? this.isLiked,
      replies: replies ?? this.replies,
      createdAt: createdAt,
    );
  }
}
