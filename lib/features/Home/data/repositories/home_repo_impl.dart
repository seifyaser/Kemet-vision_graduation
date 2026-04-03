import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kemetvision/core/services/failure.dart';
import 'package:kemetvision/features/Home/data/dataSource/HomeRemoteDataSorce.dart';
import 'package:kemetvision/features/Home/data/models/HomeTouristPlaceInstructions.dart';
import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';
import 'package:kemetvision/features/Home/domain/repositories/home_repo.dart';

class HomeRepoImpl extends HomeRepo {
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeRepoImpl({required this.homeRemoteDataSource});

  @override
  Future<Either<Failure, List<HomeTouristPlaceEntity>>> getPlacesBookingNow() async {
    try {
      final items = await homeRemoteDataSource.getPlaces();

        // Filter items where booking is not null or empty
      final filtered = items
          .where((item) => item.booking != null && item.booking!.isNotEmpty)
          .toList();
           print("response getPlacesBookingNow: $filtered");

      return Right(filtered);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      }
      return Left(ServerFailure( e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<HomeTouristPlaceInstructions>>> getInstructions() async {
    try {
      final items = await homeRemoteDataSource.getInstructions();

      return Right(items);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      }
      return Left(ServerFailure( e.toString()));
    }
  }
  
  
}
