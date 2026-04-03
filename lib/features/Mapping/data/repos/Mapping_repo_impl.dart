import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kemetvision/core/services/failure.dart';
import 'package:kemetvision/features/Mapping/data/dataSource/MappingRemoteDataSource.dart';
import 'package:kemetvision/features/Mapping/data/mappers/tourist_place_mapper.dart';
import 'package:kemetvision/features/Mapping/domain/entities/MappingTouristPlaceEntity.dart';
import 'package:kemetvision/features/Mapping/domain/repos/Mapping_Repo.dart';

class MappingRepoImpl extends MappingRepo {
  final MappingRemoteDataSource mappingRemoteDataSource;

  MappingRepoImpl({required this.mappingRemoteDataSource});

  @override
  Future<Either<Failure, List<MappingTouristPlaceEntity>>> getFamousSites() async {
    try {
      final models = await mappingRemoteDataSource.getPlaces();

      final entities = models
          .map((model) => model.toEntity())  // Using the mapper extension method to convert model to entity
          .toList();

      return Right(entities);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDiorError(e));
      }
      return Left(ServerFailure( e.toString()));
    }
  }
}
