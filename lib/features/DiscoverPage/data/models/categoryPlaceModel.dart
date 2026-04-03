class CategoryPlaceModel {
  final int id;
  final String category;
  final String name;
  final double latitude;
  final double longitude;
  final String governorate;
  final String description;
  final String note;
  final String? booking;
  final String gmapsLink;
  final List<dynamic> imageLink;

  CategoryPlaceModel({
    required this.id,
    required this.category,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.governorate,
    required this.description,
    required this.note,
    this.booking,
    required this.gmapsLink,
    required this.imageLink,
  });

  factory CategoryPlaceModel.fromJson(Map<String, dynamic> json) {
    return CategoryPlaceModel(
      id: json['id'] ?? 0,
      category: json['category'] ?? '',
      name: json['name'] ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      governorate: json['governorate'] ?? '',
      description: json['description'] ?? '',
      note: json['note'] ?? '',
      booking: json['booking'],
      gmapsLink: json['gmaps_link'] ?? '',
         imageLink: json["image_link"] != null
        ? List<String>.from(json["image_link"])
        : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'governorate': governorate,
      'description': description,
      'note': note,
      'booking': booking,
      'gmaps_link': gmapsLink,
      'image_link': imageLink,
    };
  }
}
