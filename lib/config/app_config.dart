import 'package:flutter/foundation.dart';

abstract final class AppConfig {
  static const _devWebDefault = 'http://10.0.2.2:3000';
  static const _prodWebDefault = 'https://ecobogota.com';

  static String get webBaseUrl {
    const envUrl = String.fromEnvironment('WEB_BASE_URL');
    if (envUrl.isNotEmpty) return envUrl;
    return kReleaseMode ? _prodWebDefault : _devWebDefault;
  }

  static String get privacyPolicyUrl => '$webBaseUrl/privacidad';
}
