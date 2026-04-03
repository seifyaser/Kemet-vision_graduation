import 'package:kemetvision/features/Mapping/domain/entities/MappingTouristPlaceEntity.dart';

abstract class MappingSitesState {}

class MappingSitesInitial extends MappingSitesState {}

class MappingSitesLoading extends MappingSitesState {}

class MappingSitesSuccess extends MappingSitesState {
  final List<MappingTouristPlaceEntity> sites;
  

  MappingSitesSuccess(this.sites);
}

class MappingSitesFailure extends MappingSitesState {
  final String message;

  MappingSitesFailure(this.message);
}
