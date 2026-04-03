import 'package:kemetvision/core/services/api_service.dart';
import 'package:kemetvision/features/Mapping/data/models/MappingTouristPlaceModel.dart';

abstract class MappingRemoteDataSource {
  Future<List<MappingTouristPlaceModel>> getPlaces();
}

class MappingRemoteDataSourceImpl extends MappingRemoteDataSource {
  final ApiService apiService;

  MappingRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<MappingTouristPlaceModel>> getPlaces() async {
    final response = await apiService.get(endPoint: "/sites");

    final List dataList = response["data"];

    return dataList
        .map((item) => MappingTouristPlaceModel.fromJson(item))
        .toList();
  }
}
