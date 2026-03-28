import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';
import 'package:imdb_apps/features/series/domain/repositories/top_series_repository.dart';

class TopSeriesUsecase {
  // create instance of repository
  final TopSeriesRepository topSeriesRepository;

  const TopSeriesUsecase({required this.topSeriesRepository});

  Future<Either<Failure, SerieListEntities>> getAllTopSeries() async {
    return await topSeriesRepository.getAllTopSeries();
  }

  Future<Either<Failure, SerieListEntities>> getAllPopularSeries() async {
    return await topSeriesRepository.getAllPopularSeries();
  }
}
