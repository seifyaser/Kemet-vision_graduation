import 'package:kemetvision/core/services/failure.dart';
import 'package:kemetvision/features/Home/data/models/HomeTouristPlaceInstructions.dart';
import 'package:kemetvision/features/Home/domain/entities/HomeTouristPlaceEntity.dart';
import 'package:dartz/dartz.dart';
abstract class HomeRepo {
  Future<Either<Failure, List<HomeTouristPlaceEntity> >> getPlacesBookingNow();
  Future<Either<Failure, List<HomeTouristPlaceInstructions> >> getInstructions();
}