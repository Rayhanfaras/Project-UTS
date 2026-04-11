import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  // Inisialisasi storage
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Kunci (key) untuk menyimpan token
  static const String _tokenKey = 'jwt_token';

  // Menyimpan token ke brankas
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  // Mengambil token dari brankas
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  // Menghapus token (digunakan saat Logout)
  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }
}