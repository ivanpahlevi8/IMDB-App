import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search-series/data/datasource/search_serie_remote_datasource.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_list_entity.dart';
import 'package:imdb_apps/features/search-series/domain/entity/search_serie_query_entity.dart';
import 'package:imdb_apps/features/search-series/domain/repository/search_serie_repository.dart';

class SearchSerieRepositoryImpl implements SearchSerieRepository {
  // create instance of datasource
  final SearchSerieRemoteDatasourceImpl searchSerieRemoteDatasourceImpl;

  const SearchSerieRepositoryImpl(
      {required this.searchSerieRemoteDatasourceImpl});

  @override
  Future<Either<Failure, SearchSerieListEntity>> searchSerie(
      SearchSerieQueryEntity query, String title) async {
    try {
      // get data
      SearchSerieListEntity data =
          await searchSerieRemoteDatasourceImpl.searchSerie(
        title,
        query.isPrimaryTitle,
        query.isOriginalTItle,
        query.genre,
        query.isAdult,
        query.averageRatingFrom,
        query.averageRatingTo,
        query.numVotesFrom,
        query.numVotesTo,
        query.startYearFrom,
        query.startYearTo,
        query.countriesOfOrigin,
        query.spokenLanguages,
      );

      return Right(data);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting data search serie"));
    }
  }
}
