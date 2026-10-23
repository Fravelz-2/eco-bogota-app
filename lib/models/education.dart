class EducationArticle {
  const EducationArticle({
    required this.title,
    required this.slug,
    required this.excerpt,
    required this.category,
    this.content = '',
  });

  final String title;
  final String slug;
  final String excerpt;
  final String category;
  final String content;
}

class EducationChallenge {
  const EducationChallenge({
    this.id,
    required this.title,
    required this.description,
    required this.targetCount,
    required this.rewardPoints,
    this.progress = 0,
  });

  final String? id;
  final String title;
  final String description;
  final int targetCount;
  final int rewardPoints;
  final double progress;
}

extension EducationChallengeProgress on EducationChallenge {
  EducationChallenge copyWithProgress(double progress) {
    return EducationChallenge(
      id: id,
      title: title,
      description: description,
      targetCount: targetCount,
      rewardPoints: rewardPoints,
      progress: progress,
    );
  }
}
