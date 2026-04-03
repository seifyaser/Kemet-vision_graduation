import 'package:kemetvision/core/services/api_service.dart';
import 'package:kemetvision/features/Home/data/models/HomeTouristPlaceInstructions.dart';
import 'package:kemetvision/features/Home/data/models/TouristPlaceModel.dart';
import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';

abstract class HomeRemoteDataSource {
  Future<List<HomeTouristPlaceEntity>> getPlaces();
  Future<List<HomeTouristPlaceInstructions>> getInstructions();
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  final ApiService apiService;

  HomeRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<HomeTouristPlaceEntity>> getPlaces() async {
    final response = await apiService.get(endPoint: "/sites");

    final List dataList = response["data"];
     print("response getPlacesBookingNow: $response");

    return dataList
        .map((item) => HomeTouristPlaceModel.fromJson(item))
        .toList();
        
  }

  @override
  Future<List<HomeTouristPlaceInstructions>> getInstructions() async {
    final response = await apiService.get(endPoint: "/instructions");

    final List dataList = response["data"];
      print("response getInstructions: $response");
    return dataList
        .map((item) => HomeTouristPlaceInstructions.fromJson(item))
        .toList();
  }
}
