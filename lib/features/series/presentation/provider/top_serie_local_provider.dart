import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/core/services/service_locator.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/series/data/datasource/top_series_local_datasource.dart';
import 'package:imdb_apps/features/series/data/repositories/top_series_local_repository_impl.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';
import 'package:imdb_apps/features/series/domain/usecase/top_series_local_usecase.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'top_serie_local_provider.g.dart';

@riverpod
class TopSerieLocalProvider extends _$TopSerieLocalProvider {
  @override
  Future<SerieListEntities> build() async {
    return await search();
  }

  Future<SerieListEntities> search() async {
    // get isar dependency
    final isar = sl<Isar>();

    // create top serie local data source
    TopSeriesLocalDatasourceImpl topSeriesLocalDatasourceImpl =
        TopSeriesLocalDatasourceImpl(isar: isar);

    // create movie local imagre datasource
    TopMoviesImageDatasourceImpl topMoviesImageDatasourceImpl =
        TopMoviesImageDatasourceImpl(dio: Dio());

    // create top serie local repository
    TopSeriesLocalRepositoryImpl topSeriesLocalRepositoryImpl =
        TopSeriesLocalRepositoryImpl(
            topSeriesLocalDatasourceImpl: topSeriesLocalDatasourceImpl,
            topMoviesImageDatasourceImpl: topMoviesImageDatasourceImpl);

    // create top serie local usecase
    TopSeriesLocalUsecase topSeriesLocalUsecase = TopSeriesLocalUsecase(
        topSeriesLocalRepository: topSeriesLocalRepositoryImpl);

    Either<Failure, SerieListEntities> response =
        await topSeriesLocalUsecase.getTopSerieLocal();

    return response.fold((error) {
      return SerieListEntities(allSeries: []);
    }, (data) {
      return data;
    });
  }
}
