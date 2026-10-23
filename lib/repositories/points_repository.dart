import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/mock_data.dart';
import '../models/recycling_point.dart';
import '../models/repository_result.dart';
import '../services/api_client.dart';
import 'package:latlong2/latlong.dart';

class PointsRepository {
  PointsRepository({ApiClient? client}) : _client = client ?? ApiClient();

  static const _cacheKey = 'cached_points';

  final ApiClient _client;

  Future<RepositoryResult<List<RecyclingPoint>>> fetchPoints({
    double? lat,
    double? lng,
    String? material,
  }) async {
    try {
      final query = <String>[
        if (lat != null) 'lat=$lat',
        if (lng != null) 'lng=$lng',
        if (material != null) 'material=${Uri.encodeComponent(material)}',
      ].join('&');
      final path = query.isEmpty ? '/points' : '/points?$query';
      final list = await _client.getList(path);
      final points = list.map(_fromJson).toList();
      await _saveCache(points);
      return RepositoryResult(data: points, usedMock: false);
    } catch (_) {
      final cached = await _loadCache();
      if (cached != null && cached.isNotEmpty) {
        return RepositoryResult(data: cached, usedMock: true);
      }
      return RepositoryResult(
        data: _filterMock(material),
        usedMock: true,
      );
    }
  }

  List<RecyclingPoint> _filterMock(String? material) {
    if (material == null || material.isEmpty) {
      return MockData.recyclingPoints;
    }
    return MockData.recyclingPoints
        .where((p) => p.materials.any(
              (m) => m.toLowerCase().contains(material.toLowerCase()),
            ))
        .toList();
  }

  Future<void> _saveCache(List<RecyclingPoint> points) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = points.map(_toJson).toList();
    await prefs.setString(_cacheKey, jsonEncode(encoded));
  }

  Future<List<RecyclingPoint>?> _loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return null;
    try {
      final list = jsonDecode(raw) as List;
      return list
          .cast<Map<String, dynamic>>()
          .map(_fromJson)
          .toList();
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> _toJson(RecyclingPoint point) => {
        'id': point.id,
        'name': point.name,
        'latitude': point.location.latitude,
        'longitude': point.location.longitude,
        'address': point.address,
        'materials': point.materials,
        'hours': point.hours,
        'distanceKm': point.distanceKm,
      };

  RecyclingPoint _fromJson(Map<String, dynamic> json) {
    return RecyclingPoint(
      id: json['id'] as String,
      name: json['name'] as String,
      location: LatLng(
        (json['latitude'] as num).toDouble(),
        (json['longitude'] as num).toDouble(),
      ),
      address: json['address'] as String,
      materials: (json['materials'] as List).cast<String>(),
      hours: json['hours'] as String,
      distanceKm: (json['distanceKm'] as num?)?.toDouble() ?? 0,
      category: _parseCategory(json['category'] as String?),
    );
  }

  PointCategory _parseCategory(String? raw) {
    switch (raw?.toLowerCase()) {
      case 'batteries':
        return PointCategory.batteries;
      case 'bulbs':
        return PointCategory.bulbs;
      case 'electronics':
        return PointCategory.electronics;
      case 'oil':
        return PointCategory.oil;
      case 'medication':
        return PointCategory.medication;
      case 'clothing':
        return PointCategory.clothing;
      default:
        return PointCategory.general;
    }
  }
}
