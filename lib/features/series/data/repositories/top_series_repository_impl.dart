import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/series/data/datasource/top_series_datasource.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';
import 'package:imdb_apps/features/series/domain/repositories/top_series_repository.dart';

class TopSeriesRepositoryImpl implements TopSeriesRepository {
  // create instance of series data source
  final TopSeriesDatasourceImpl topSeriesDatasourceImpl;

  const TopSeriesRepositoryImpl({required this.topSeriesDatasourceImpl});

  @override
  Future<Either<Failure, SerieListEntities>> getAllTopSeries() async {
    try {
      SerieListEntities movieListEntities =
          await topSeriesDatasourceImpl.getTopSeries();

      return Right(movieListEntities);
    } on ServerException {
      return Left(ServerFailure(errorMessage: "Error when getting top series"));
    }
  }

  @override
  Future<Either<Failure, SerieListEntities>> getAllPopularSeries() async {
    try {
      SerieListEntities movieListEntities =
          await topSeriesDatasourceImpl.getPopularSeries();

      return Right(movieListEntities);
    } on ServerException {
      return Left(ServerFailure(errorMessage: "Error when getting top series"));
    }
  }
}
