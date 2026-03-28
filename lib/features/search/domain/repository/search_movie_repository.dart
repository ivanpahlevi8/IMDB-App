import 'package:dartz/dartz.dart';
import 'package:imdb_apps/core/errors/failure.dart';
import 'package:imdb_apps/features/search/domain/entity/item_list_search_entitiy.dart';

abstract class SearchMovieRepository {
  Future<Either<Failure, ItemListSearchEntitiy>> searchMovies({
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
  });
}
