import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/domain/entity/item_list_search_entitiy.dart';
import 'package:imdb_apps/features/search/domain/repository/search_movie_repository.dart';

class SearchMovieUsecase {
  // create instance of repository
  final SearchMovieRepository searchMovieRepository;

  const SearchMovieUsecase({required this.searchMovieRepository});

  Future<Either<Failure, ItemListSearchEntitiy>> searchMovie({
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
    return searchMovieRepository.searchMovies(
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
  }
}
