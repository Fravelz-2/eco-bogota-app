import '../data/mock_data.dart';
import '../models/education.dart';
import '../models/repository_result.dart';
import '../services/api_client.dart';

class EducationRepository {
  EducationRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  Future<RepositoryResult<List<EducationArticle>>> fetchArticles() async {
    try {
      final list = await _client.getList('/articles?limit=20');
      return RepositoryResult(
        data: list
            .map(
              (json) => EducationArticle(
                title: json['title'] as String,
                slug: json['slug'] as String,
                excerpt: json['excerpt'] as String,
                category: json['category'] as String,
                content: (json['content'] as String?) ?? '',
              ),
            )
            .toList(),
        usedMock: false,
      );
    } catch (_) {
      return RepositoryResult(
        data: MockData.educationCategories
            .map(
              (c) => EducationArticle(
                title: c.$1,
                slug: c.$3,
                excerpt: c.$2,
                category: 'Educación',
              ),
            )
            .toList(),
        usedMock: true,
      );
    }
  }

  Future<EducationArticle?> fetchArticleBySlug(String slug) async {
    try {
      final json = await _client.get('/articles/$slug');
      return EducationArticle(
        title: json['title'] as String,
        slug: json['slug'] as String,
        excerpt: json['excerpt'] as String,
        category: json['category'] as String,
        content: (json['content'] as String?) ?? '',
      );
    } catch (_) {
      return null;
    }
  }

  Future<RepositoryResult<List<EducationChallenge>>> fetchActiveChallenges() async {
    try {
      final list = await _client.getList('/challenges/active');
      return RepositoryResult(
        data: list
            .map(
              (json) => EducationChallenge(
                id: json['id'] as String?,
                title: json['title'] as String,
                description: json['description'] as String,
                targetCount: json['targetCount'] as int,
                rewardPoints: json['rewardPoints'] as int,
              ),
            )
            .toList(),
        usedMock: false,
      );
    } catch (_) {
      return RepositoryResult(
        data: const [
          EducationChallenge(
            title: 'Reto de la semana',
            description:
                'Clasifica 5 residuos diferentes esta semana y gana puntos ecológicos.',
            targetCount: 5,
            rewardPoints: 50,
          ),
        ],
        usedMock: true,
      );
    }
  }
}
