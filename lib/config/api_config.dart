import 'package:flutter/foundation.dart';

abstract final class ApiConfig {
  static const _devDefault = 'http://10.0.2.2:3001/api/v1';
  static const _prodDefault = 'https://api.ecobogota.com/api/v1';

  static String get baseUrl {
    const envUrl = String.fromEnvironment('API_BASE_URL');
    if (envUrl.isNotEmpty) return envUrl;
    return kReleaseMode ? _prodDefault : _devDefault;
  }
}
