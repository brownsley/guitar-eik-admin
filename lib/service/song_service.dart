import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:guitar_eik_admin/service/api_service.dart';

class SongService {
  final ApiService _apiService;

  SongService({required this._apiService});

  Future<void> createSong(
    String title,
    String lyric,
    List<int> artists,
    File cover,
  ) async {
    try {
      FormData data = FormData.fromMap({
        "title": title,
        "lyric": lyric,
        "artists": artists,
        "file": await MultipartFile.fromFile(
          cover.path,
          filename: cover.path.split('/').last,
        ),
      });
      final response = await _apiService.dio.post(
        "/songs",
        data: data,
        options: Options(headers: {"Content-Type": "multipart/form-data"}),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception("Failed to create song: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? "Connection Error");
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Error: $e");

        print("StackTrace: $stackTrace");
      }
    }
  }
}
