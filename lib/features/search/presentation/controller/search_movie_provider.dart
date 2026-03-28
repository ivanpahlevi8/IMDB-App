import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/data/datasource/search_movie_remote_datasource.dart';
import 'package:imdb_apps/features/search/data/repository/search_movie_repository_impl.dart';
import 'package:imdb_apps/features/search/domain/entity/filter_entity.dart';
import 'package:imdb_apps/features/search/domain/entity/item_list_search_entitiy.dart';
import 'package:imdb_apps/features/search/domain/usecase/search_movie_usecase.dart';
import 'package:imdb_apps/features/search/presentation/controller/filter_movie_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_movie_provider.g.dart';

@riverpod
class SearchMovie extends _$SearchMovie {
  @override
  Future<ItemListSearchEntitiy> build() async {
    ref.listen<FilterEntity>(filterMovieProvider, (prev, next) {});
    return ItemListSearchEntitiy(allItems: []);
  }

  Future<void> searchMovie({
    String? primaryTitle,
    String? originalTitle,
  }) async {
    state = AsyncValue.loading();
    try {
      // get the reference
      FilterEntity filterValue = ref.read(filterMovieProvider);

      // get data
      final getData = await search(
        primaryTitle: filterValue.isPrimaryTitle == null
            ? null
            : filterValue.isPrimaryTitle == false
                ? null
                : primaryTitle,
        originalTitle: filterValue.isOriginalTitle == null
            ? null
            : filterValue.isOriginalTitle == false
                ? null
                : originalTitle,
        genre: filterValue.genre,
        isAdult: filterValue.isAdult,
        averageRatingFrom: filterValue.averageRatingFrom,
        averageRatingTo: filterValue.averageRatingTo,
        numVotesFrom: filterValue.numVotesFrom,
        numVotesTo: filterValue.numVotesTo,
        startYearFrom: filterValue.startYearFrom,
        startYearTo: filterValue.startYearTo,
        countriesOfOrigin: filterValue.countriesOfOrigin,
        spokenLanguages: filterValue.spokenLanguage,
      );

      if (getData == null) {
        state = AsyncValue.error(
            Error(), StackTrace.fromString("Error when getting data"));
      } else {
        state = AsyncValue.data(getData);
      }
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<ItemListSearchEntitiy?> search({
    String? primaryTitle,
    String? originalTitle,
    String? genre,
    bool? isAdult,
    double? averageRatingFrom,
    double? averageRatingTo,
    int? numVotesFrom,
    int? numVotesTo,
    int? startYearFrom,
    int? startYearTo,
    String? countriesOfOrigin,
    String? spokenLanguages,
  }) async {
    // create instance of remote data source
    SearchMovieRemoteDatasourceImpl searchMovieRemoteDatasourceImpl =
        SearchMovieRemoteDatasourceImpl(dio: Dio());

    // create instance of repository
    SearchMovieRepositoryImpl searchMovieRepositoryImpl =
        SearchMovieRepositoryImpl(
            searchMovieRemoteDatasourceImpl: searchMovieRemoteDatasourceImpl);

    // create instance of usecase
    SearchMovieUsecase searchMovieUsecase =
        SearchMovieUsecase(searchMovieRepository: searchMovieRepositoryImpl);

    // get data
    Either<Failure, ItemListSearchEntitiy> data =
        await searchMovieUsecase.searchMovie(
      primaryTitle: primaryTitle,
      originalTitle: originalTitle,
      genre: genre,
      isAdult: isAdult,
      averageRatingFrom: averageRatingFrom,
      averageRatingTo: averageRatingTo,
      numVotesFrom: numVotesFrom,
      numVotesTo: numVotesTo,
      startYearFrom: startYearFrom,
      startYearTo: startYearTo,
      countriesOfOrigin: countriesOfOrigin,
      spokenLanguages: spokenLanguages,
    );

    return data.fold((error) {
      return null;
    }, (data) {
      return data;
    });
  }
}
