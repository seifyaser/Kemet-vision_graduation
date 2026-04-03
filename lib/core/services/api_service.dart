import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio) {
    _dio.options = BaseOptions(
      baseUrl: "https://kemet-now-backend-fohi.vercel.app",
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    );
  }

  Future<Map<String, dynamic>> get({required String endPoint}) async {
    final response = await _dio.get(endPoint);
    return response.data;
  }

  Future<Response> post({
    required String endPoint,
    required Map<String, dynamic> data,
    String? baseUrl,
  }) async {
    final options = baseUrl != null
        ? Options(headers: {'Content-Type': 'application/json'})
        : null;
    return _dio.post(
      baseUrl != null ? '$baseUrl$endPoint' : endPoint,
      data: data,
      options: options,
    );
  }

  Future<Response> postFormData({
    required String endPoint,
    required FormData formData,
    String? baseUrl,
  }) async {
    return _dio.post(
      baseUrl != null ? '$baseUrl$endPoint' : endPoint,
      data: formData,
    );
  }
}
