import '../data/mock_data.dart';
import '../models/recycler_point.dart';
import '../models/repository_result.dart';
import '../services/api_client.dart';

class RecyclersRepository {
  RecyclersRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  Future<RepositoryResult<List<RecyclerPoint>>> fetchVerified() async {
    try {
      final list = await _client.getList('/recyclers');
      return RepositoryResult(
        data: list
            .map(
              (json) => RecyclerPoint(
                id: json['id'] as String,
                name: json['name'] as String,
                latitude: (json['latitude'] as num).toDouble(),
                longitude: (json['longitude'] as num).toDouble(),
                address: json['address'] as String,
                materials: (json['materials'] as List).cast<String>(),
                schedule: json['schedule'] as String,
                phone: json['phone'] as String?,
                whatsapp: json['whatsapp'] as String?,
                association: json['association'] as String?,
              ),
            )
            .toList(),
        usedMock: false,
      );
    } catch (_) {
      return RepositoryResult(data: MockData.recyclers, usedMock: true);
    }
  }
}
