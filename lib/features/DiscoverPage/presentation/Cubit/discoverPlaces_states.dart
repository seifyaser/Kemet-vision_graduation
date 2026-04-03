import 'package:kemetvision/features/DiscoverPage/data/models/categoryPlaceModel.dart';

abstract class DiscoverPlacesState {}

class DiscoverPlacesInitial extends DiscoverPlacesState {}

class DiscoverPlacesLoading extends DiscoverPlacesState {}

class DiscoverPlacesSuccess extends DiscoverPlacesState {
  final List<CategoryPlaceModel> places;
  final bool isOffline;

  DiscoverPlacesSuccess(this.places, {this.isOffline = false});
}

class DiscoverPlacesEmpty extends DiscoverPlacesState {}

class DiscoverPlacesError extends DiscoverPlacesState {
  final String message;

  DiscoverPlacesError(this.message);
}
