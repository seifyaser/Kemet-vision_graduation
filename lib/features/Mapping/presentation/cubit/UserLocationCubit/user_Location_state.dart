abstract class UserLocationState {}

class UserLocationInitial extends UserLocationState {}

class UserLocationLoading extends UserLocationState {}

class UserLocationSuccess extends UserLocationState {
  final double latitude;
  final double longitude;
  final String cityName;
  UserLocationSuccess({required this.latitude, required this.longitude, required this.cityName});
}

class UserLocationFailure extends UserLocationState {
  final String message;
  UserLocationFailure(this.message);
}

class UserLocationServiceDisabled extends UserLocationState {} // جديدة