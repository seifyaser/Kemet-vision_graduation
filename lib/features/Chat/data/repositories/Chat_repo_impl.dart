import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kemetvision/core/services/failure.dart';
import 'package:kemetvision/features/Chat/data/dataSource/ChatRemoteDataSource.dart';
import 'package:kemetvision/features/Chat/domain/repos/chat_repo.dart';

class ChatRepoImpl implements ChatRepo {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepoImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, String>> sendMessage(String question) async {
    try {
      final response = await remoteDataSource.sendMessage(question);
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDiorError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> sendImageMessage(
      String imagePath, String question) async {
    try {
      final response =
          await remoteDataSource.sendImageMessage(imagePath, question);
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDiorError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
