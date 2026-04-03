import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kemetvision/core/services/failure.dart';
import 'package:kemetvision/features/DiscoverPage/data/dataSource/DiscoverLocalDataSource.dart';
import 'package:kemetvision/features/DiscoverPage/data/dataSource/DiscoverRemoteDataSource.dart';
import 'package:kemetvision/features/DiscoverPage/data/models/categoryPlaceModel.dart';

class DiscoverRepo {
  final DiscoverRemotedatasource discoverRemotedatasource;

  DiscoverRepo({required this.discoverRemotedatasource});
}

class DiscoverRepoImpl implements DiscoverRepo {
  @override
  final DiscoverRemotedatasource discoverRemotedatasource;
  final DiscoverLocalDataSource discoverLocalDataSource;

  DiscoverRepoImpl({
    required this.discoverRemotedatasource,
    required this.discoverLocalDataSource,
  });

  /// Fetches places from remote, caches them locally.
  /// On failure, falls back to cached data.
  /// Returns (places, isOffline) tuple.
  Future<Either<Failure, (List<CategoryPlaceModel>, bool)>> getCategoryPlaces(
      String category) async {
    try {
      final places =
          await discoverRemotedatasource.getCategoryPlaces(category);

      // Cache the fresh data locally
      await discoverLocalDataSource.cachePlaces(category, places);

      return Right((places, false));
    } catch (e) {
      if (e is DioException) {
        log('DiscoverRepoImpl Error: ${e.message}');
      }

      // Try loading from cache
      final cachedPlaces =
          await discoverLocalDataSource.getCachedPlaces(category);

      if (cachedPlaces.isNotEmpty) {
        return Right((cachedPlaces, true));
      }

      // No cache available — return the error
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
