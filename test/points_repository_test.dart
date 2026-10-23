import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:eco_bogota/models/recycling_point.dart';
import 'package:eco_bogota/repositories/points_repository.dart';
import 'package:eco_bogota/services/api_client.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('fetchPoints maps category from API payload', () async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});

    final client = ApiClient(
      client: MockClient((request) async {
        return http.Response(
          jsonEncode([
            {
              'id': 'p1',
              'name': 'Punto pilas',
              'latitude': 4.6,
              'longitude': -74.08,
              'address': 'Calle 1',
              'materials': ['pilas'],
              'hours': '8-17',
              'category': 'batteries',
            },
          ]),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
      storage: const FlutterSecureStorage(),
    );

    final repo = PointsRepository(client: client);
    final result = await repo.fetchPoints();

    expect(result.usedMock, isFalse);
    expect(result.data.first.category, PointCategory.batteries);
  });
}
