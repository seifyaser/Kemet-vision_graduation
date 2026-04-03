import 'package:kemetvision/features/Mapping/data/models/MappingTouristPlaceModel.dart';
import 'package:kemetvision/features/Mapping/domain/entities/MappingTouristPlaceEntity.dart';



extension MappingTouristPlaceMapper on MappingTouristPlaceModel {
  MappingTouristPlaceEntity toEntity() {
    return MappingTouristPlaceEntity(
      name: name,
      gmapsLink: gmapsLink,
      imageLink: imageLink, 
      latitude: latitude,
      longitude: longitude,
    );
  }
}

