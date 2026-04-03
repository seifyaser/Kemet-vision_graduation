import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';

class HomeTouristPlaceModel extends HomeTouristPlaceEntity {
  const HomeTouristPlaceModel({
   
    required super.name,
    required super.latitude,
    required super.longitude,
    required super.governorate,
    required super.description,
    required super.note,
    required super.booking,
    required super.gmapsLink,
    required super.imageLink,
  });

  factory HomeTouristPlaceModel.fromJson(Map<String, dynamic> json) {
    return HomeTouristPlaceModel(

      name: json["name"] ?? "",
      latitude: (json["latitude"] ?? 0).toDouble(),

      longitude: (json["longitude"] ?? 0).toDouble(),

      governorate: json["governorate"] ?? "",
      description: json["description"] ?? "",
      note: json["note"] ?? "",
      booking: json["booking"] ?? null,
      gmapsLink: json["gmaps_link"] ?? "",
         imageLink: json["image_link"] != null
        ? List<String>.from(json["image_link"])
        : [],
    );
  }
}
