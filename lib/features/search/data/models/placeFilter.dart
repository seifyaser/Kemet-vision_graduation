class PlaceFilter {
  final String? governorate;
  final String? category;
  final bool onlyWithBooking;

  PlaceFilter({
    this.governorate,
    this.category,
    this.onlyWithBooking = false,
  });
}
