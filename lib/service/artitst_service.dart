import 'dart:io';

import 'package:dio/dio.dart';
import 'package:guitar_eik_admin/model/artist_model.dart';
import 'package:guitar_eik_admin/service/api_service.dart';

class ArtitstService {
  final ApiService _apiService;

  ArtitstService({required this._apiService});

  Future<List<ArtistModel>> artistSearch(String query) async {
    try {
      final response = await _apiService.dio.get(
        "/artists/search",
        queryParameters: {"query": query},
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ArtistModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load artists");
      }
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }

  Future<void> create(String name, File avater, String socialLink) async {
    try {
      FormData formData = FormData.fromMap({
        "name": name,
        "socialLink": socialLink,
        "file": await MultipartFile.fromFile(
          avater.path,
          filename: avater.path.split('/').last,
        ),
      });
      final Response response = await _apiService.dio.post(
        "/artists",
        data: formData,
        options: Options(headers: {"Content-Type": "multipart/form-data"}),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception("Failed to create artist: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? "Connection Error");
    } catch (e) {
      rethrow;
    }
  }
}
