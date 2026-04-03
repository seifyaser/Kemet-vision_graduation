class HomeTouristPlaceEntity {


  final String name;
  final double latitude;
  final double longitude;
  final String governorate;
  final String description;
  final String note;
  final String? booking;
  final String gmapsLink;
  final List<dynamic> imageLink;

  const HomeTouristPlaceEntity({

    required this.name,
    required this.latitude,
    required this.longitude,
    required this.governorate,
    required this.description,
    required this.note,
    required this.booking,
    required this.gmapsLink,
    required this.imageLink,
  });
}
