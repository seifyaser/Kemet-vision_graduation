class HomeTouristPlaceInstructions {
  final String imageUrl;
  final String place;
  final List<String> instructions;
  final String source;
  final bool isOfficialSource;

  HomeTouristPlaceInstructions({
    required this.imageUrl,
    required this.place,
    required this.instructions,
    required this.source,
    required this.isOfficialSource,
  });

  factory HomeTouristPlaceInstructions.fromJson(Map<String, dynamic> json) {

    final raw = json['instructions'] ?? "";


    final parsed = raw
        .toString()
        .split("\n")
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    return HomeTouristPlaceInstructions(
      imageUrl: json['image_url'] ?? '',
      place: json['place'] ?? '',
      instructions: parsed,
      source: json['source'] ?? '',
      isOfficialSource: json['is_official_source'] ?? false,
    );
  }
}
