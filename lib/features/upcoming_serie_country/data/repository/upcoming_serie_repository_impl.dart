import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/upcoming_serie_country/data/datasource/upcoming_serie_remote_datasource.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/entity/upcoming_serie_entity.dart';
import 'package:imdb_apps/features/upcoming_serie_country/domain/repository/upcoming_serie_repository.dart';

class UpcomingSerieRepositoryImpl implements UpcomingSerieRepository {
  // create instance of datasource
  final UpcomingSerieRemoteDatasource upcomingSerieRemoteDatasource;

  const UpcomingSerieRepositoryImpl(
      {required this.upcomingSerieRemoteDatasource});

  @override
  Future<Either<Failure, UpcomingSerieEntity>> getUpcomingSerie(
      {required String nationId}) async {
    try {
      final data = await upcomingSerieRemoteDatasource.getUpcomingSerie(
          nationId: nationId);

      return Right(data);
    } on ServerException {
      return Left(ServerFailure(
          errorMessage:
              "Error when getting upcoming serie on country  : $nationId"));
    }
  }
}
