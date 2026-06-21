import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:guitar_eik_admin/screen/login_screen.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class TokenService {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<void> checkTokenStatus(BuildContext context) async {
    String? token = await _secureStorage.read(key: 'token');

    if (token != null && token.isNotEmpty) {
      try {
        bool isExpired = JwtDecoder.isExpired(token);

        if (isExpired) {
          await _secureStorage.delete(key: 'token');

          if (context.mounted) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => LoginPage()),
              (route) => false,
            );
          }
        }
      } catch (e) {
        await _secureStorage.delete(key: 'token');
      }
    }
  }
}
