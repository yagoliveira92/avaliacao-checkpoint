import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:usedev_uninassau/src/services/cart_service.dart';

class AuthService {
  static const String _tokenKey = 'jwt_token';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return _storage.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Salva o token e carrega o carrinho do usuário.
  Future<void> loginAndLoad(String token, String userId) async {
    await saveToken(token);
    await CartService().loadCart(userId);
  }

  /// Remove o token e limpa a sessão do carrinho da memória.
  Future<void> logout() async {
    await deleteToken();
    CartService().clearSession();
  }
}
