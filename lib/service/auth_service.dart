import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:guitar_eik_admin/service/api_service.dart';

class AuthService {
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  final ApiService _apiService;

  AuthService({required this._apiService});
  Future<void> logOut() async {
    _secureStorage.delete(key: "token");
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: "token");
  }

  Future<String?> login(String userId, String password) async {
    try {
      final response = await _apiService.dio.post(
        "/auth/login",
        data: {"employeeId": userId, "password": password},
      );
      if (response.statusCode == 200 && response.data != null) {
        final String jwtToken = response.data.toString();
        await _secureStorage.write(key: "token", value: jwtToken);
        return jwtToken;
      }
    } catch (e) {
      print("AuthService Login Error: $e");
      rethrow;
    }
    return null;
  }
}
