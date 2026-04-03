import 'package:dartz/dartz.dart';
import 'package:kemetvision/core/services/failure.dart';
import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';
import 'package:kemetvision/features/search/data/datasource/SearchLocalDataSource.dart';
import 'package:kemetvision/features/search/data/datasource/SearchRemoteDataSource.dart';
import 'package:kemetvision/features/search/data/models/placeFilter.dart';

abstract class SearchRepo {
  Future<Either<Failure, List<HomeTouristPlaceEntity>>> getPlacesSearch(
    String query,
    PlaceFilter? filters,
  );

  // 🔹 Search history
  Future<Either<Failure, List<String>>> getSearchHistory();
  Future<Either<Failure, Unit>> saveSearchQuery(String query);
  Future<Either<Failure, Unit>> clearSearchHistory();
}


class SearchRepoImpl implements SearchRepo {
  final Searchremotedatasource searchremotedatasource;
  final SearchHistoryLocalDataSource historyLocalDataSource;

  SearchRepoImpl({
    required this.searchremotedatasource,
    required this.historyLocalDataSource,
  });

  @override
  Future<Either<Failure, List<HomeTouristPlaceEntity>>> getPlacesSearch(
    String query,
    PlaceFilter? filters,
  ) async {
    try {
      final items = await searchremotedatasource.getPlaces();

      final searchText = query.trim().toLowerCase();

      List<HomeTouristPlaceEntity> filtered = items.where((place) {
        final name = place.name.toLowerCase();
        return name.contains(searchText);
      }).toList();

      if (filters != null) {
        if (filters.governorate != null) {
          filtered = filtered
              .where((place) => place.governorate == filters.governorate)
              .toList();
        }

        if (filters.onlyWithBooking) {
          filtered = filtered
              .where(
                (p) => p.booking != null && p.booking!.isNotEmpty,
              )
              .toList();
        }
      }

      return Right(filtered);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // =========================
  // Search history
  // =========================

  @override
  Future<Either<Failure, List<String>>> getSearchHistory() async {
    try {
      final history = await historyLocalDataSource.getHistory();
      return Right(history);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveSearchQuery(String query) async {
    try {
      await historyLocalDataSource.saveQuery(query);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> clearSearchHistory() async {
    try {
      await historyLocalDataSource.clearHistory();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
