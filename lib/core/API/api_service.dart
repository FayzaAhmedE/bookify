import 'dart:convert' show jsonDecode;

import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  ApiService(this._dio);

  final _baseUrl = "https://openlibrary.org/";

  Future<Map<String, dynamic>> get({required String endpoint}) async {
    final response = await _dio.get('$_baseUrl$endpoint');
    if (response.data is Map<String, dynamic>) {
      return response.data;
    }
    if (response.data is String) {
      return Map<String, dynamic>.from(jsonDecode(response.data));
    }
    return Map<String, dynamic>.from(response.data);
  }
}
