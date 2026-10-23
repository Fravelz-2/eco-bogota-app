import 'education.dart';

class UserChallenge {
  const UserChallenge({
    required this.id,
    required this.progress,
    required this.challenge,
    this.completedAt,
  });

  final String id;
  final int progress;
  final DateTime? completedAt;
  final EducationChallenge challenge;

  double get progressRatio =>
      challenge.targetCount == 0
          ? 0
          : (progress / challenge.targetCount).clamp(0.0, 1.0);

  bool get isCompleted => completedAt != null;
}
