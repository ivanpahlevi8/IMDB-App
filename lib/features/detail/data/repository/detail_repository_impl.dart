import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/detail/data/datasource/detail_remote_datasource.dart';
import 'package:imdb_apps/features/detail/data/model/detail_model.dart';
import 'package:imdb_apps/features/detail/domain/repository/detail_repository.dart';

class DetailRepositoryImpl implements DetailRepository {
  // create instance of datasource
  final DetailRemoteDatasourceImpl detailRemoteDatasourceImpl;

  const DetailRepositoryImpl({required this.detailRemoteDatasourceImpl});

  @override
  Future<Either<Failure, DetailModel>> getDetail({required String id}) async {
    try {
      // get data
      final data = await detailRemoteDatasourceImpl.getDetail(id);

      return Right(data);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting detail with id $id"));
    }
  }
}
