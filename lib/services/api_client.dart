import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';

const _tokenKey = 'access_token';

typedef UnauthorizedCallback = Future<void> Function();

class ApiClient {
  ApiClient._({http.Client? client, FlutterSecureStorage? storage})
      : _client = client ?? http.Client(),
        _storage = storage ?? const FlutterSecureStorage();

  static final ApiClient instance = ApiClient._();

  factory ApiClient({http.Client? client, FlutterSecureStorage? storage}) {
    if (client != null || storage != null) {
      return ApiClient._(client: client, storage: storage);
    }
    return instance;
  }

  final http.Client _client;
  final FlutterSecureStorage _storage;
  UnauthorizedCallback? onUnauthorized;

  Future<String?> get token => _storage.read(key: _tokenKey);

  Future<void> setToken(String? value) async {
    if (value == null) {
      await _storage.delete(key: _tokenKey);
    } else {
      await _storage.write(key: _tokenKey, value: value);
    }
  }

  Future<Map<String, dynamic>> get(String path) async {
    final res = await _client.get(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: await _headers(),
    );
    return _decode(res);
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final res = await _client.post(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: await _headers(),
      body: body != null ? jsonEncode(body) : null,
    );
    return _decode(res);
  }

  Future<Map<String, dynamic>> postMultipart(
    String path, {
    required Map<String, String> fields,
    String? fileField,
    File? file,
  }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('${ApiConfig.baseUrl}$path'),
    );
    final t = await token;
    if (t != null) {
      request.headers['Authorization'] = 'Bearer $t';
    }
    request.fields.addAll(fields);
    if (fileField != null && file != null) {
      request.files.add(
        await http.MultipartFile.fromPath(fileField, file.path),
      );
    }
    final streamed = await _client.send(request);
    final res = await http.Response.fromStream(streamed);
    return _decode(res);
  }

  Future<List<Map<String, dynamic>>> getList(String path) async {
    final res = await _client.get(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: await _headers(),
    );
    if (res.statusCode == 401) {
      await _handleUnauthorized();
      throw ApiException(res.statusCode, _safeBody(res.body));
    }
    if (res.statusCode >= 400) {
      throw ApiException(res.statusCode, _safeBody(res.body));
    }
    final decoded = jsonDecode(res.body);
    if (decoded is List) {
      return decoded.cast<Map<String, dynamic>>();
    }
    if (decoded is Map<String, dynamic> && decoded['data'] is List) {
      return (decoded['data'] as List).cast<Map<String, dynamic>>();
    }
    throw ApiException(res.statusCode, 'Expected list or paginated response');
  }

  Future<Map<String, String>> _headers() async {
    final t = await token;
    return {
      'Content-Type': 'application/json',
      if (t != null) 'Authorization': 'Bearer $t',
    };
  }

  Future<Map<String, dynamic>> _decode(http.Response res) async {
    if (res.statusCode == 401) {
      await _handleUnauthorized();
      throw ApiException(res.statusCode, _safeBody(res.body));
    }
    if (res.statusCode >= 400) {
      throw ApiException(res.statusCode, _safeBody(res.body));
    }
    if (res.body.isEmpty) return {};
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  Future<void> _handleUnauthorized() async {
    await setToken(null);
    final callback = onUnauthorized;
    if (callback != null) {
      await callback();
    }
  }

  String _safeBody(String body) {
    if (body.length <= 200) return body;
    return '${body.substring(0, 200)}…';
  }

  void close() => _client.close();
}

class ApiException implements Exception {
  ApiException(this.statusCode, this.body);
  final int statusCode;
  final String body;

  @override
  String toString() => 'ApiException($statusCode): $body';
}
