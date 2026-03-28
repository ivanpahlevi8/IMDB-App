import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search-series/data/datasource/search_serie_remote_datasource.dart';
import 'package:imdb_apps/features/search-series/data/repository/search_serie_repository_impl.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_list_entity.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_query_entity.dart';
import 'package:imdb_apps/features/search-series/domain/usecase/search_serie_usecase.dart';
import 'package:imdb_apps/features/search-series/presentation/provider/search_serie_filter_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_serie_provider.g.dart';

@riverpod
class SearchSerie extends _$SearchSerie {
  @override
  Future<SearchSerieListEntity> build() async {
    ref.listen<SearchSerieQueryEntity>(
        searchSerieFilterProvider, (prev, next) {});
    return SearchSerieListEntity(allSerie: []);
  }

  Future<void> searchSeries(String strTitle) async {
    state = AsyncValue.loading();

    try {
      // get data
      SearchSerieListEntity data = await search(strTitle);

      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<SearchSerieListEntity> search(String strTitle) async {
    // create instance of datasource
    SearchSerieRemoteDatasourceImpl searchSerieRemoteDatasourceImpl =
        SearchSerieRemoteDatasourceImpl(dio: Dio());

    // create instance of repository
    SearchSerieRepositoryImpl searchSerieRepositoryImpl =
        SearchSerieRepositoryImpl(
            searchSerieRemoteDatasourceImpl: searchSerieRemoteDatasourceImpl);

    // create instance of usecase
    SearchSerieUsecase searchSerieUsecase =
        SearchSerieUsecase(searchSerieRepository: searchSerieRepositoryImpl);

    // get query from provider
    SearchSerieQueryEntity queryEntity = ref.read(searchSerieFilterProvider);

    // get data
    Either<Failure, SearchSerieListEntity> getData =
        await searchSerieUsecase.searchSerie(queryEntity, strTitle);

    // return data
    return getData.fold((error) {
      return SearchSerieListEntity(allSerie: []);
    }, (data) {
      return data;
    });
  }
}
