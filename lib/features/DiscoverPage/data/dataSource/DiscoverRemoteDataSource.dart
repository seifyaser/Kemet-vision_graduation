
import 'package:kemetvision/core/services/api_service.dart';
import 'package:kemetvision/features/DiscoverPage/data/models/categoryPlaceModel.dart';

abstract class DiscoverRemotedatasource {
  Future<List<CategoryPlaceModel>> getCategoryPlaces(String category);

}

class DiscoverRemotedatasourceImpl extends DiscoverRemotedatasource {
  final ApiService apiService;

  DiscoverRemotedatasourceImpl({required this.apiService});

  @override
  Future<List<CategoryPlaceModel>> getCategoryPlaces(String category) async {
    final response = await apiService.get(
      endPoint: '/category/$category',
    );
    // log('DiscoverRemotedatasourceImpl Response: $response');
    final List data = response['data'];

    return data
        .map((item) => CategoryPlaceModel.fromJson(item))
        .toList();
  }
}
