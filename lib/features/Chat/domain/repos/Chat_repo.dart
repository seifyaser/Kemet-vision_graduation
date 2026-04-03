import 'package:dartz/dartz.dart';
import 'package:kemetvision/core/services/failure.dart';

abstract class ChatRepo {
  Future<Either<Failure, String>> sendMessage(String question);
  Future<Either<Failure, String>> sendImageMessage(
      String imagePath, String question);
}
