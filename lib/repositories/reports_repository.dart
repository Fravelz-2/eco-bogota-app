import 'dart:convert';
import 'dart:io';

import '../models/report_type.dart';
import '../models/citizen_report.dart';
import '../services/api_client.dart';

class ReportsRepository {
  ReportsRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  static const _typeMap = {
    ReportType.illegalDump: 'ILLEGAL_DUMP',
    ReportType.fullContainer: 'FULL_CONTAINER',
    ReportType.hazardousWaste: 'HAZARDOUS_WASTE',
    ReportType.other: 'OTHER',
  };

  Future<void> submit({
    required ReportType type,
    required String description,
    required double latitude,
    required double longitude,
    String? address,
    String? photoPath,
  }) async {
    String? imageBase64;
    if (photoPath != null) {
      final bytes = await File(photoPath).readAsBytes();
      imageBase64 = base64Encode(bytes);
    }

    await _client.post('/reports', body: {
      'type': _typeMap[type],
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      if (imageBase64 != null) 'imageBase64': imageBase64,
    });
  }

  Future<List<CitizenReport>> fetchMine() async {
    final res = await _client.get('/reports/me');
    final raw = res['data'];
    final list = raw is List ? raw : <dynamic>[];
    return list
        .map((e) => CitizenReport.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
