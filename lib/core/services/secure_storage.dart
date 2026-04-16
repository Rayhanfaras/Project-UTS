import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  static const _keyToken = 'auth_token';

  Future<void> saveToken(String token) async =>
      _storage.write(key: _keyToken, value: token);

  Future<String?> getToken() async => _storage.read(key: _keyToken);

  Future<void> deleteToken() async => _storage.delete(key: _keyToken);
}
