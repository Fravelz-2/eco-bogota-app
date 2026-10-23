import '../models/user_stats.dart';
import '../data/mock_data.dart';
import '../models/repository_result.dart';
import '../services/api_client.dart';

class StatsRepository {
  StatsRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  Future<RepositoryResult<UserStats>> fetchStats() async {
    try {
      final json = await _client.get('/classifications/me/stats');
      return RepositoryResult(
        data: UserStats(
          recycledKg: (json['recycledKg'] as num).toDouble(),
          co2AvoidedKg: (json['co2AvoidedKg'] as num).toDouble(),
          participationDays: json['participationDays'] as int,
          challengesCompleted: json['challengesCompleted'] as int,
          classificationsCount: json['classificationsCount'] as int,
        ),
        usedMock: false,
      );
    } catch (_) {
      return RepositoryResult(data: MockData.userStats, usedMock: true);
    }
  }
}
