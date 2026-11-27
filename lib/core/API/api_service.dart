import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  ApiService(this._dio);

  final _baseUrl = "https://openlibrary.org/";

  Future<Map<String, dynamic>> get({required String endpoint}) async {
    Response response = await _dio.get('$_baseUrl$endpoint');
    return response.data;
  }
}
