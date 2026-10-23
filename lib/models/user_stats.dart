class UserStats {
  const UserStats({
    required this.recycledKg,
    required this.co2AvoidedKg,
    required this.participationDays,
    required this.challengesCompleted,
    required this.classificationsCount,
  });

  final double recycledKg;
  final double co2AvoidedKg;
  final int participationDays;
  final int challengesCompleted;
  final int classificationsCount;
}
