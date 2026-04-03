
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/core/utils/calculateDistance.dart';
import 'package:kemetvision/features/Mapping/domain/entities/MappingTouristPlaceEntity.dart';
import 'package:kemetvision/features/Mapping/domain/repos/Mapping_Repo.dart';
import 'nearest_place_state.dart';

class NearestPlaceCubit extends Cubit<NearestPlaceState> {
  final MappingRepo mappingRepo;

  bool _alreadyCalculated = false; // 👈 هنا (متغير عضو في الكلاس)

  NearestPlaceCubit(this.mappingRepo)
      : super(NearestPlaceInitial());

  Future<void> findNearestPlace({
    required double userLat,
    required double userLng,
  }) async {
    // 👇 Guard في أول الدالة
    if (_alreadyCalculated) return;
    _alreadyCalculated = true;

    emit(NearestPlaceLoading());

    final result = await mappingRepo.getFamousSites();

    result.fold(
      (failure) {
        _alreadyCalculated = false; // 👈 لو فشل نسمح بالمحاولة تاني
        emit(NearestPlaceFailure(failure.message));
      },
      (places) {
        if (places.isEmpty) {
          _alreadyCalculated = false; // 👈 نفس الكلام
          emit(NearestPlaceFailure("No places found"));
          return;
        }

        // حساب أقرب مكان
        MappingTouristPlaceEntity nearestPlace = places.first;
        double shortestDistance = double.infinity;

        for (final place in places) {
          final distance = calculateDistanceKm(
            lat1: userLat,
            lon1: userLng,
            lat2: place.latitude,
            lon2: place.longitude,
          );

          if (distance < shortestDistance) {
            shortestDistance = distance;
            nearestPlace = place;
          }
        }

        emit(
          NearestPlaceSuccess(
            place: nearestPlace,
            distanceKm: shortestDistance,
          ),
        );
      },
    );
  }

  // (اختياري) لو حابب تسمح بإعادة الحساب يدويًا
  void resetCalculation() {
    _alreadyCalculated = false;
  }
}
