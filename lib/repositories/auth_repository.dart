import 'dart:convert';

import '../services/api_client.dart';

class AuthResult {
  const AuthResult._({required this.success, this.error});

  final bool success;
  final String? error;

  factory AuthResult.ok() => const AuthResult._(success: true);
  factory AuthResult.fail(String message) =>
      AuthResult._(success: false, error: message);
}

class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.ecoPoints = 0,
  });

  final String id;
  final String email;
  final String? name;
  final String role;
  final int ecoPoints;
}

class AuthRepository {
  AuthRepository({ApiClient? client}) : _client = client ?? ApiClient();

  final ApiClient _client;

  Future<bool> get isLoggedIn async => (await _client.token) != null;

  Future<AuthResult> login(String email, String password) async {
    try {
      final json = await _client.post('/auth/login', body: {
        'email': email,
        'password': password,
      });
      await _client.setToken(json['accessToken'] as String);
      return AuthResult.ok();
    } on ApiException catch (e) {
      return AuthResult.fail(_parseError(e));
    } catch (_) {
      return AuthResult.fail('No se pudo iniciar sesión.');
    }
  }

  Future<AuthResult> register(String email, String password, {String? name}) async {
    try {
      final json = await _client.post('/auth/register', body: {
        'email': email,
        'password': password,
        if (name != null) 'name': name,
      });
      await _client.setToken(json['accessToken'] as String);
      return AuthResult.ok();
    } on ApiException catch (e) {
      return AuthResult.fail(_parseError(e));
    } catch (_) {
      return AuthResult.fail('No se pudo registrar la cuenta.');
    }
  }

  Future<bool> validateSession() async {
    try {
      await _client.get('/auth/me');
      return true;
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await logout();
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<AuthUser?> currentUser() async {
    try {
      final json = await _client.get('/auth/me');
      final user = json['user'] as Map<String, dynamic>;
      return AuthUser(
        id: user['id'] as String,
        email: user['email'] as String,
        name: user['name'] as String?,
        role: user['role'] as String,
        ecoPoints: user['ecoPoints'] as int? ?? 0,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> logout() => _client.setToken(null);

  Future<AuthResult> forgotPassword(String email) async {
    try {
      await _client.post('/auth/forgot-password', body: {'email': email});
      return AuthResult.ok();
    } catch (_) {
      return AuthResult.fail('No se pudo enviar el enlace. Intenta de nuevo.');
    }
  }

  Future<AuthResult> resetPassword(String token, String newPassword) async {
    try {
      await _client.post('/auth/reset-password', body: {
        'token': token,
        'newPassword': newPassword,
      });
      return AuthResult.ok();
    } catch (_) {
      return AuthResult.fail('Enlace inválido o expirado.');
    }
  }

  String _parseError(ApiException e) {
    try {
      final json = jsonDecode(e.body) as Map<String, dynamic>;
      final message = json['message'];
      if (message is String) return message;
      if (message is List) return message.join(', ');
    } catch (_) {}
    return 'Credenciales inválidas.';
  }
}
