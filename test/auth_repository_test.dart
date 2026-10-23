import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:eco_bogota/repositories/auth_repository.dart';
import 'package:eco_bogota/services/api_client.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('validateSession clears token on 401', () async {
    FlutterSecureStorage.setMockInitialValues({
      'access_token': 'expired-token',
    });

    final client = ApiClient(
      client: MockClient((request) async {
        if (request.url.path.endsWith('/auth/me')) {
          return http.Response('Unauthorized', 401);
        }
        return http.Response('{}', 200);
      }),
      storage: const FlutterSecureStorage(),
    );

    final repo = AuthRepository(client: client);
    final valid = await repo.validateSession();

    expect(valid, isFalse);
    expect(await client.token, isNull);
  });
}
