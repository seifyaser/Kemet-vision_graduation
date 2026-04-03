class MappingTouristPlaceModel {
  final String name;
  final String gmapsLink;
  final List<dynamic> imageLink;
  final double latitude;
  final double longitude;
  final String governorate;
  final String description;
  final String note;
  final String booking;
  
  const MappingTouristPlaceModel({
    required this.name,
    required this.gmapsLink,
    required this.imageLink,
    required this.latitude,
    required this.longitude,
    required this.governorate,
    required this.description,
    required this.note,
    required this.booking,
  });

  factory MappingTouristPlaceModel.fromJson(Map<String, dynamic> json) {
    return MappingTouristPlaceModel(
      name: json["name"] ?? "",
      gmapsLink: json["gmaps_link"] ?? "",
       imageLink: json["image_link"] != null
        ? List<String>.from(json["image_link"])
        : [],
      latitude: json["latitude"] ?? 0.0,
      longitude: json["longitude"] ?? 0.0,
      governorate: json["governorate"] ?? "",
      description: json["description"] ?? "",
      note: json["note"] ?? "",
      booking: json["booking"] ?? "",
    );
  }
}
