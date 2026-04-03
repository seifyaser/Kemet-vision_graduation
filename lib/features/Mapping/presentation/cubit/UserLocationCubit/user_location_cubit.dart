import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

import 'package:kemetvision/core/services/location_permission_service.dart';
import 'package:kemetvision/core/utils/reverse_geocoding.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_Location_state.dart';

class UserLocationCubit extends Cubit<UserLocationState> {
  final LocationPermissionService locationPermissionService;

  /// يمنع جلب الموقع أكتر من مرة إلا لو force = true
  bool _alreadyFetched = false;

  UserLocationCubit(this.locationPermissionService)
      : super(UserLocationInitial());

  /// 🔄 جلب موقع المستخدم
  /// [force] = true → إعادة جلب حتى لو جاب قبل كده
  Future<void> getUserLocation({bool force = false}) async {
    // Guard ذكي: امنع التكرار إلا لو المستخدم طلب Refresh
    if (!force && _alreadyFetched && state is UserLocationSuccess) {
      return;
    }

    _alreadyFetched = true;
    emit(UserLocationLoading());

    try {
      /// 1️⃣ فحص الـ permission والـ service
      final checkResult =
          await locationPermissionService.checkAndRequest();

      if (checkResult == LocationCheckResult.serviceDisabled) {
        emit(UserLocationServiceDisabled());
        _alreadyFetched = false; // نسمح بإعادة المحاولة
        return;
      }

      if (checkResult == LocationCheckResult.permissionDenied ||
          checkResult ==
              LocationCheckResult.permissionDeniedForever) {
        throw Exception("Location permission denied");
      }

      /// 2️⃣ جلب الموقع
      Position position;
      try {
        position = await Geolocator.getCurrentPosition(
          locationSettings:  AndroidSettings(
            accuracy: LocationAccuracy.best,
            forceLocationManager: true,
            distanceFilter: 0,
          ),
        ).timeout(const Duration(seconds: 12));
      } catch (_) {
        // fallback
        final lastKnown =
            await Geolocator.getLastKnownPosition();
        if (lastKnown == null) {
          throw Exception("Unable to get user location");
        }
        position = lastKnown;
      }

      final double lat = position.latitude;
      final double lng = position.longitude;

      /// 3️⃣ Reverse geocoding
      String cityName;
      try {
        cityName = await getCityName(
          latitude: lat,
          longitude: lng,
        ).timeout(const Duration(seconds: 6));
      } catch (_) {
        cityName = "Unknown location";
      }

      /// ✅ Success
      emit(
        UserLocationSuccess(
          latitude: lat,
          longitude: lng,
          cityName: cityName,
        ),
      );

      log(
        "UserLocation success: $lat, $lng, city: $cityName",
      );
    } catch (e) {
      _alreadyFetched = false;
      emit(UserLocationFailure(e.toString()));
      log("UserLocation error: $e");
    }
  }

  /// 🔁 Retry بعد تفعيل Location Service
  void retryAfterServiceEnabled() {
    if (state is UserLocationServiceDisabled) {
      getUserLocation(force: true);
    }
  }

  @override
  Future<void> close() {
    _alreadyFetched = false;
    return super.close();
  }
}