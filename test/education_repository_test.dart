import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:eco_bogota/repositories/education_repository.dart';
import 'package:eco_bogota/services/api_client.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('EducationRepository', () {
    test('fetchArticles returns API data when request succeeds', () async {
      FlutterSecureStorage.setMockInitialValues({});

      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response(
            jsonEncode([
              {
                'title': 'Guía de pilas',
                'slug': 'pilas-bogota',
                'excerpt': 'Cómo reciclar pilas',
                'category': 'Residuos especiales',
                'content': 'Contenido completo',
              },
            ]),
            200,
            headers: {'content-type': 'application/json'},
          );
        }),
        storage: const FlutterSecureStorage(),
      );

      final repo = EducationRepository(client: client);
      final result = await repo.fetchArticles();

      expect(result.usedMock, isFalse);
      expect(result.data, hasLength(1));
      expect(result.data.first.slug, 'pilas-bogota');
      expect(result.data.first.content, 'Contenido completo');
    });

    test('fetchArticles falls back to mock when API fails', () async {
      FlutterSecureStorage.setMockInitialValues({});

      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('Server error', 500);
        }),
        storage: const FlutterSecureStorage(),
      );

      final repo = EducationRepository(client: client);
      final result = await repo.fetchArticles();

      expect(result.usedMock, isTrue);
      expect(result.data, isNotEmpty);
    });

    test('fetchArticleBySlug returns null on 404', () async {
      FlutterSecureStorage.setMockInitialValues({});

      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('Not found', 404);
        }),
        storage: const FlutterSecureStorage(),
      );

      final repo = EducationRepository(client: client);
      final article = await repo.fetchArticleBySlug('missing');

      expect(article, isNull);
    });
  });

  group('ApiClient HTTP errors', () {
    test('get throws ApiException with status and body on 400', () async {
      FlutterSecureStorage.setMockInitialValues({});

      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('{"message":"Bad request"}', 400);
        }),
        storage: const FlutterSecureStorage(),
      );

      expect(
        () => client.get('/points'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 400)
              .having((e) => e.body, 'body', contains('Bad request')),
        ),
      );
    });

    test('getList throws ApiException on 500', () async {
      FlutterSecureStorage.setMockInitialValues({});

      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('Internal error', 500);
        }),
        storage: const FlutterSecureStorage(),
      );

      expect(
        () => client.getList('/articles'),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 500),
        ),
      );
    });
  });
}
