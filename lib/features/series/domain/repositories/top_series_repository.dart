import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';

abstract class TopSeriesRepository {
  Future<Either<Failure, SerieListEntities>> getAllTopSeries();
  Future<Either<Failure, SerieListEntities>> getAllPopularSeries();
}
