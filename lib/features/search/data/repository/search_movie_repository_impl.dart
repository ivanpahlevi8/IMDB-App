import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/exceptions.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/data/datasource/search_movie_remote_datasource.dart';
import 'package:imdb_apps/features/search/domain/entity/item_list_search_entitiy.dart';
import 'package:imdb_apps/features/search/domain/repository/search_movie_repository.dart';

class SearchMovieRepositoryImpl implements SearchMovieRepository {
  // create instance of datasource
  final SearchMovieRemoteDatasourceImpl searchMovieRemoteDatasourceImpl;

  const SearchMovieRepositoryImpl(
      {required this.searchMovieRemoteDatasourceImpl});

  @override
  Future<Either<Failure, ItemListSearchEntitiy>> searchMovies(
      {String? primaryTitle,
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
      String? spokenLanguages}) async {
    // get data
    try {
      final data = await searchMovieRemoteDatasourceImpl.getMovie(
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

      return Right(data);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting detail of movies"));
    }
  }
}
