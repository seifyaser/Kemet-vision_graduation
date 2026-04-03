import 'package:kemetvision/core/services/api_service.dart';
import 'package:kemetvision/features/Home/data/models/TouristPlaceModel.dart';
import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';

abstract class Searchremotedatasource {
  Future<List<HomeTouristPlaceEntity>> getPlaces();

}

class SearchRemoteDataSourceImpl extends Searchremotedatasource {
  final ApiService apiService;

 SearchRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<HomeTouristPlaceEntity>> getPlaces() async {
    final response = await apiService.get(endPoint: "/sites");

    final List dataList = response["data"];
     print("response getPlacesBookingNow: $response");

    return dataList
        .map((item) => HomeTouristPlaceModel.fromJson(item))
        .toList();
        
  }

}
