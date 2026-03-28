import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';
import 'package:imdb_apps/features/series/domain/repositories/top_series_local_repository.dart';

class TopSeriesLocalUsecase {
  // create instance of reposiroty
  final TopSeriesLocalRepository topSeriesLocalRepository;

  const TopSeriesLocalUsecase({required this.topSeriesLocalRepository});

  Future<Either<Failure, String>> addTopSerieLocal(
      {required SerieEntities serieEntities}) async {
    return await topSeriesLocalRepository.addTopSerieLocal(
        serieEntities: serieEntities);
  }

  Future<Either<Failure, SerieListEntities>> getTopSerieLocal() async {
    return await topSeriesLocalRepository.getAllTopSerieLocal();
  }

  Future<Either<Failure, String>> deleteTopSerieLocal({
    required String serieId,
    required String imagePath,
  }) async {
    return await topSeriesLocalRepository.deleteTopSerieLocal(
      serieId: serieId,
      serieImagePath: imagePath,
    );
  }
}
