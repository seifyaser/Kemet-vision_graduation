import 'package:kemetvision/features/Mapping/domain/entities/MappingTouristPlaceEntity.dart';

abstract class NearestPlaceState {}

class NearestPlaceInitial extends NearestPlaceState {}

class NearestPlaceLoading extends NearestPlaceState {}

class NearestPlaceSuccess extends NearestPlaceState {
  final MappingTouristPlaceEntity place;
  final double distanceKm;

  NearestPlaceSuccess({
    required this.place,
    required this.distanceKm,
  });
}

class NearestPlaceFailure extends NearestPlaceState {
  final String message;

  NearestPlaceFailure(this.message);
}
