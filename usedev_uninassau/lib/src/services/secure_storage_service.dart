import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:usedev_uninassau/src/models/auth_session_model.dart';
import 'package:usedev_uninassau/src/models/login_response_model.dart';

class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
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
    try {
      final expiresAt = DateTime.now().add(validade);

      await _storage.write(key: _tokenKey, value: login.accessToken);
      await _storage.write(key: _usernameKey, value: login.username);
      await _storage.write(key: _emailKey, value: login.email);
      await _storage.write(
        key: _expiresAtKey,
        value: expiresAt.toIso8601String(),
      );
    } catch (error) {
      throw Exception('Nao foi possivel salvar a sessao: $error');
    }
  }

  Future<String?> buscarToken() async {
    try {
      return _storage.read(key: _tokenKey);
    } catch (error) {
      throw Exception('Nao foi possivel buscar o token: $error');
    }
  }

  Future<AuthSessionModel?> buscarSessaoValida() async {
    try {
      final token = await _storage.read(key: _tokenKey);
      final username = await _storage.read(key: _usernameKey);
      final email = await _storage.read(key: _emailKey);
      final expiresAtText = await _storage.read(key: _expiresAtKey);
      final expiresAt = DateTime.tryParse(expiresAtText ?? '');

      if (token == null && username == null && expiresAtText == null) {
        return null;
      }

      if (token == null ||
          username == null ||
          expiresAt == null ||
          DateTime.now().isAfter(expiresAt)) {
        await removerSessao();
        return null;
      }

      return AuthSessionModel(
        token: token,
        username: username,
        email: email ?? '',
        expiresAt: expiresAt,
      );
    } catch (error) {
      throw Exception('Nao foi possivel carregar a sessao: $error');
    }
  }

  Future<void> removerSessao() async {
    try {
      await _storage.delete(key: _tokenKey);
      await _storage.delete(key: _usernameKey);
      await _storage.delete(key: _emailKey);
      await _storage.delete(key: _expiresAtKey);
    } catch (error) {
      throw Exception('Nao foi possivel remover a sessao: $error');
    }
  }
}
