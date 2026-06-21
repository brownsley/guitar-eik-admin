import 'package:dio/dio.dart';

class ApiService {
  late final Dio _dio;

  Dio get dio => _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://www.brownsley.online',
        connectTimeout: const Duration(seconds: 50),

        receiveTimeout: const Duration(seconds: 30),

        sendTimeout: const Duration(seconds: 30),
      ),
    );

    // _dio.interceptors.add(
    //   InterceptorsWrapper(
    //     onRequest: (options, handler) async {
    //       String? token = await _storage.read(key: "token");
    //       if (token != null) {
    //         options.headers["Authorization"] = "Bearer $token";
    //       }
    //       return handler.next(options);
    //     },
    //     onError: (DioException e, handler) async {
    //       if (e.response?.statusCode == 401) {
    //         await _storage.delete(key: "token");
    //       }
    //       return handler.next(e);
    //     },
    //   ),
    // );
  }
}
