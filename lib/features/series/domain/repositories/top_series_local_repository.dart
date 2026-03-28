import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';

abstract class TopSeriesLocalRepository {
  Future<Either<Failure, String>> addTopSerieLocal(
      {required SerieEntities serieEntities});

  Future<Either<Failure, SerieListEntities>> getAllTopSerieLocal();

  Future<Either<Failure, String>> deleteTopSerieLocal({
    required String serieId,
    required String serieImagePath,
  });
}
