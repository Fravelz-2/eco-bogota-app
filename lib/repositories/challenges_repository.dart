import '../models/education.dart';
import '../models/repository_result.dart';
import '../models/user_challenge.dart';
import '../services/api_client.dart';

class ChallengesRepository {
  ChallengesRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  Future<RepositoryResult<List<UserChallenge>>> fetchMine() async {
    try {
      final list = await _client.getList('/challenges/me');
      return RepositoryResult(
        data: list.map(_fromJson).toList(),
        usedMock: false,
      );
    } catch (_) {
      return const RepositoryResult(data: [], usedMock: true);
    }
  }

  Future<bool> join(String challengeId) async {
    try {
      await _client.post('/challenges/$challengeId/join');
      return true;
    } catch (_) {
      return false;
    }
  }

  UserChallenge _fromJson(Map<String, dynamic> json) {
    final challengeJson = json['challenge'] as Map<String, dynamic>;
    return UserChallenge(
      id: json['id'] as String,
      progress: json['progress'] as int? ?? 0,
      completedAt: json['completedAt'] != null
          ? DateTime.tryParse(json['completedAt'] as String)
          : null,
      challenge: EducationChallenge(
        id: challengeJson['id'] as String,
        title: challengeJson['title'] as String,
        description: challengeJson['description'] as String,
        targetCount: challengeJson['targetCount'] as int,
        rewardPoints: challengeJson['rewardPoints'] as int,
      ),
    );
  }
}
