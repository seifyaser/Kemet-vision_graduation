import 'package:dartz/dartz.dart';
import 'package:kemetvision/core/services/failure.dart';
import 'package:kemetvision/features/Mapping/domain/entities/MappingTouristPlaceEntity.dart';

abstract class MappingRepo {
  Future<Either<Failure, List<MappingTouristPlaceEntity> >> getFamousSites();
}