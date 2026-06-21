import 'package:flutter/material.dart';
import 'package:guitar_eik_admin/screen/home_screen.dart';
import 'package:guitar_eik_admin/screen/login_screen.dart';
import 'package:guitar_eik_admin/service/api_service.dart';
import 'package:guitar_eik_admin/service/auth_service.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AuthWrapper extends StatelessWidget {
  final AuthService _authService = AuthService(apiService: ApiService());
  AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _authService.getToken(),
      builder: (BuildContext context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData && snapshot.data != null) {
          String token = snapshot.data!;
          bool isExpired = JwtDecoder.isExpired(token);
          if (isExpired) {
            _authService.logOut();
            return LoginPage();
          } else {
            return HomePage();
          }
        } else {
          return LoginPage();
        }
      },
    );
  }
}
