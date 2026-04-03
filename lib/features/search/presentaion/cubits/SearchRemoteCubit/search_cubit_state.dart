import 'package:meta/meta.dart';
import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';
import 'package:kemetvision/features/search/data/models/placeFilter.dart';

@immutable
sealed class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final List<HomeTouristPlaceEntity> results;

  SearchSuccess(this.results);
}

class SearchEmpty extends SearchState {}

class SearchError extends SearchState {
  final String message;

  SearchError(this.message);
}
