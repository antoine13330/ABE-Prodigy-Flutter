import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthGuard {
  static Future<bool> isAuthenticated() async {
    try {
      const storage = FlutterSecureStorage();
      final token = await storage.read(key: 'auth_token');
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}

