import 'package:geocoding/geocoding.dart';

// Gets the city name from the given latitude and longitude by using reverse geocoding package.

Future<String> getCityName({
  required double latitude,
  required double longitude,
}) async {
  final placemarks = await placemarkFromCoordinates(
    latitude,
    longitude,
  );

  if (placemarks.isEmpty) return "Unknown location";

  final place = placemarks.first;

  // locality = city
  // administrativeArea = governorate
  return place.locality?.isNotEmpty == true
      ? place.locality!
      : place.administrativeArea ?? "Unknown location";
}
