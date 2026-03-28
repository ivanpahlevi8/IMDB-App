import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/core/services/service_locator.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/series/data/datasource/top_series_local_datasource.dart';
import 'package:imdb_apps/features/series/data/repositories/top_series_local_repository_impl.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_entities.dart';
import 'package:imdb_apps/features/series/domain/usecase/top_series_local_usecase.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_series_local_provider.g.dart';

@riverpod
class AddSeriesLocal extends _$AddSeriesLocal {
  @override
  Future<String?> build() async {
    return null;
  }

  Future<void> insertData({required SerieEntities seriesEntites}) async {
    state = AsyncValue.loading();

    try {
      String response = await addData(serieEntities: seriesEntites);

      state = AsyncValue.data(response);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<String> addData({required SerieEntities serieEntities}) async {
    // create instance of isar
    final isar = sl<Isar>();

    // create instance for datasource
    TopSeriesLocalDatasourceImpl topSeriesLocalDatasource =
        TopSeriesLocalDatasourceImpl(isar: isar);

    // create instance for movies image repository
    TopMoviesImageDatasourceImpl topMoviesImageDatasourceImpl =
        TopMoviesImageDatasourceImpl(dio: Dio());

    // create instance for repository
    TopSeriesLocalRepositoryImpl topSeriesLocalDatasourceImpl =
        TopSeriesLocalRepositoryImpl(
            topSeriesLocalDatasourceImpl: topSeriesLocalDatasource,
            topMoviesImageDatasourceImpl: topMoviesImageDatasourceImpl);

    // create instance for usecase
    TopSeriesLocalUsecase topSeriesLocalUsecase = TopSeriesLocalUsecase(
        topSeriesLocalRepository: topSeriesLocalDatasourceImpl);

    // add series
    Either<Failure, String> response = await topSeriesLocalUsecase
        .addTopSerieLocal(serieEntities: serieEntities);

    // return respose
    return response.fold((e) {
      return "Error when inserting series to local $e";
    }, (data) {
      return data;
    });
  }
}
