import 'package:dio/dio.dart';
import 'package:kemetvision/core/services/api_service.dart';

const _chatBaseUrl = 'https://easygoing-blackishly-damon.ngrok-free.dev';

abstract class ChatRemoteDataSource {
  Future<String> sendMessage(String question);
  Future<String> sendImageMessage(String imagePath, String question);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final ApiService apiService;

  ChatRemoteDataSourceImpl(this.apiService);

  @override
  Future<String> sendMessage(String question) async {
    final response = await apiService.post(
      endPoint: '/ask',
      data: {'question': question},
      baseUrl: _chatBaseUrl,
    );
    return _extractResponse(response);
  }

  @override
  Future<String> sendImageMessage(String imagePath, String question) async {
    final formData = FormData.fromMap({
      'question': question,
      'file': await MultipartFile.fromFile(imagePath),
    });

    final response = await apiService.postFormData(
      endPoint: '/ask_image',
      formData: formData,
      baseUrl: _chatBaseUrl,
    );
    return _extractResponse(response);
  }

  String _extractResponse(Response response) {
    if (response.statusCode == 200) {
      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;
        return data['answer'] ?? data['response'] ?? data.toString();
      }
      return response.data.toString();
    }
    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      type: DioExceptionType.badResponse,
    );
  }
}
