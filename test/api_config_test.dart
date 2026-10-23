import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eco_bogota/config/api_config.dart';

void main() {
  test('ApiConfig default URL targets local API in debug', () {
    expect(kDebugMode, isTrue);
    expect(ApiConfig.baseUrl, contains('/api/v1'));
  });
}
