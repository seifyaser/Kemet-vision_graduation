class MappingTouristPlaceEntity {


  final String name;
  final double latitude;
  final double longitude;
  final String gmapsLink;
  final List<dynamic> imageLink;

  const MappingTouristPlaceEntity({

    required this.name,
    required this.latitude,
    required this.longitude,
    required this.gmapsLink,
    required this.imageLink,
  });
}
