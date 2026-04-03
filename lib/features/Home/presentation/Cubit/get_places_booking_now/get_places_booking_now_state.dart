part of 'get_places_booking_now_cubit.dart';

@immutable
sealed class GetPlacesBookingNowState {}

final class GetPlacesBookingNowInitial extends GetPlacesBookingNowState {}
final class GetPlacesBookingNowLoading extends GetPlacesBookingNowState {}
final class GetPlacesBookingNowSuccess extends GetPlacesBookingNowState {
  final List<HomeTouristPlaceEntity> places;
  GetPlacesBookingNowSuccess(this.places);
}
final class GetPlacesBookingNowError extends GetPlacesBookingNowState {
  final String message;
  GetPlacesBookingNowError(this.message);
}
