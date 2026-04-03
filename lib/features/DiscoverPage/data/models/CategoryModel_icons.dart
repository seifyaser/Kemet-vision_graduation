class CategoryModel {
  final String name;
  final String categoryslug;
  final String imageAsset;

  CategoryModel({
    required this.categoryslug,
    required this.name,
    required this.imageAsset,
  });
}

final List<CategoryModel> categories = [
  CategoryModel(
    name: "Ancient\nMonuments",
    imageAsset: "assets/AncientMoments.webp",
    categoryslug: "Ancient_Monuments",
  ),
  CategoryModel(
    name: "Temples\n& Religion",
    imageAsset:
        "assets/Temples&Religion.jpg",
    categoryslug: 'Temples_&_Religious',
  ),
  CategoryModel(
    name: "Museums\n& Exhibitions",
    imageAsset: "assets/museums.jpg",
    categoryslug: 'Museums_&_Exhibitions',
  ),
  CategoryModel(
    name: "Historical\nSites",
    imageAsset:
        "assets/HistoricalSites.jpg",
    categoryslug: "Historical_Sites",
  ),
];
