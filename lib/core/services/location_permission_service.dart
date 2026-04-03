import 'package:geolocator/geolocator.dart';

enum LocationCheckResult {
  success,
  permissionDenied,
  permissionDeniedForever,
  serviceDisabled,
}

class LocationPermissionService {
  Future<LocationCheckResult> checkAndRequest() async {
    // 1. Permission check
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      return LocationCheckResult.permissionDenied;
    }
    if (permission == LocationPermission.deniedForever) {
      return LocationCheckResult.permissionDeniedForever;
    }

    // 2. Service check
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return LocationCheckResult.serviceDisabled;
    }

    return LocationCheckResult.success;
  }
}