import 'package:dartz/dartz.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/series/data/datasource/top_series_datasource.dart';
import 'package:imdb_apps/features/series/data/repositories/top_series_repository_impl.dart';
import 'package:imdb_apps/features/series/domain/entities/serie_list_entities.dart';
import 'package:imdb_apps/features/series/domain/usecase/top_series_usecase.dart';

part 'popular_series_provider.g.dart';

@riverpod
class PopularSeries extends _$PopularSeries {
  @override
  Future<SerieListEntities> build() async {
    return search();
  }

  Future<SerieListEntities> search() async {
    // create instance of datasource
    TopSeriesDatasourceImpl topSeriesDatasourceImpl =
        TopSeriesDatasourceImpl(dio: Dio());

    // create intance of repository
    TopSeriesRepositoryImpl topSeriesRepositoryImpl = TopSeriesRepositoryImpl(
        topSeriesDatasourceImpl: topSeriesDatasourceImpl);

    // create instance of usecase
    TopSeriesUsecase topSeriesUsecase =
        TopSeriesUsecase(topSeriesRepository: topSeriesRepositoryImpl);

    // get data
    Either<Failure, SerieListEntities> data =
        await topSeriesUsecase.getAllPopularSeries();

    return data.fold((error) {
      return SerieListEntities(allSeries: []);
    }, (data) {
      return data;
    });
  }
}
