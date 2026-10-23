import 'dart:convert';
import 'dart:io';

import '../data/mock_data.dart';
import '../models/repository_result.dart';
import '../models/waste_result.dart';
import '../services/api_client.dart';

class ClassifierRepository {
  ClassifierRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  Future<RepositoryResult<WasteResult>> classify({
    String? hint,
    File? imageFile,
  }) async {
    try {
      Map<String, dynamic> json;
      if (imageFile != null) {
        final bytes = await imageFile.readAsBytes();
        final imageBase64 = base64Encode(bytes);
        json = await _client.post('/classifications', body: {
          'hint': hint,
          'imageBase64': imageBase64,
        });
      } else {
        json = await _client.post('/classifications', body: {'hint': hint});
      }
      return RepositoryResult(
        data: WasteResult(
          name: json['materialName'] as String,
          materialType: json['materialType'] as String,
          isRecyclable: json['isRecyclable'] as bool,
          bin: json['bin'] as String,
          preparation: json['preparation'] as String,
          tip: json['tip'] as String,
        ),
        usedMock: false,
      );
    } catch (_) {
      return RepositoryResult(data: MockData.defaultWasteResult, usedMock: true);
    }
  }
}
