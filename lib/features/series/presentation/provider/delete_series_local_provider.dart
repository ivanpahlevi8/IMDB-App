import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/core/services/service_locator.dart';
import 'package:imdb_apps/features/movie/data/datasource/top_movies_image_datasource.dart';
import 'package:imdb_apps/features/series/data/datasource/top_series_local_datasource.dart';
import 'package:imdb_apps/features/series/data/repositories/top_series_local_repository_impl.dart';
import 'package:imdb_apps/features/series/domain/usecase/top_series_local_usecase.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_series_local_provider.g.dart';

@riverpod
class DeleteSeriesLocal extends _$DeleteSeriesLocal {
  @override
  Future<String?> build() async {
    return null;
  }

  Future<void> deleteLocalSerie(
      {required String serieId, required String imagePath}) async {
    state = AsyncValue.loading();

    try {
      String response =
          await deleteFunc(serieId: serieId, imagePath: imagePath);

      state = AsyncValue.data(response);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<String> deleteFunc(
      {required String serieId, required String imagePath}) async {
    // get isar from dependency injection
    Isar isar = sl<Isar>();

    // create local datasource intance
    TopSeriesLocalDatasourceImpl topSeriesLocalDatasourceImpl =
        TopSeriesLocalDatasourceImpl(isar: isar);

    // create top movies image instance
    TopMoviesImageDatasourceImpl topMoviesImageDatasourceImpl =
        TopMoviesImageDatasourceImpl(dio: Dio());

    // create serie local repository instance
    TopSeriesLocalRepositoryImpl topSeriesLocalRepositoryImpl =
        TopSeriesLocalRepositoryImpl(
            topSeriesLocalDatasourceImpl: topSeriesLocalDatasourceImpl,
            topMoviesImageDatasourceImpl: topMoviesImageDatasourceImpl);

    // create serie local usecase
    TopSeriesLocalUsecase topSeriesLocalUsecase = TopSeriesLocalUsecase(
        topSeriesLocalRepository: topSeriesLocalRepositoryImpl);

    // delete data
    Either<Failure, String> response = await topSeriesLocalUsecase
        .deleteTopSerieLocal(serieId: serieId, imagePath: imagePath);

    return response.fold((error) {
      throw Exception();
    }, (data) {
      return data;
    });
  }
}
