import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:usedev_uninassau/src/models/login_response_model.dart';

class SecureStorageService {
  const SecureStorageService({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _tokenKey = 'auth_token';
  static const _usernameKey = 'auth_username';
  static const _emailKey = 'auth_email';
  static const _expiresAtKey = 'auth_expires_at';

  final FlutterSecureStorage _storage;

  Future<void> salvarSessao(
    LoginResponseModel login, {
    Duration validade = const Duration(days: 7),
  }) async {
    final expiresAt = DateTime.now().add(validade);

    await Future.wait([
      _storage.write(key: _tokenKey, value: login.accessToken),
      _storage.write(key: _usernameKey, value: login.username),
      _storage.write(key: _emailKey, value: login.email),
      _storage.write(key: _expiresAtKey, value: expiresAt.toIso8601String()),
    ]);
  }

  Future<String?> buscarToken() {
    return _storage.read(key: _tokenKey);
  }

  Future<AuthSession?> buscarSessaoValida() async {
    final token = await _storage.read(key: _tokenKey);
    final username = await _storage.read(key: _usernameKey);
    final email = await _storage.read(key: _emailKey);
    final expiresAtText = await _storage.read(key: _expiresAtKey);
    final expiresAt = DateTime.tryParse(expiresAtText ?? '');

    if (token == null ||
        username == null ||
        expiresAt == null ||
        DateTime.now().isAfter(expiresAt)) {
      await removerSessao();
      return null;
    }

    return AuthSession(
      token: token,
      username: username,
      email: email ?? '',
      expiresAt: expiresAt,
    );
  }

  Future<void> removerSessao() {
    return Future.wait([
      _storage.delete(key: _tokenKey),
      _storage.delete(key: _usernameKey),
      _storage.delete(key: _emailKey),
      _storage.delete(key: _expiresAtKey),
    ]);
  }
}

class AuthSession {
  const AuthSession({
    required this.token,
    required this.username,
    required this.email,
    required this.expiresAt,
  });

  final String token;
  final String username;
  final String email;
  final DateTime expiresAt;
}
